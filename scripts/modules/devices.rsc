# NetDoctor device discovery module

/system script remove [find name="netdoctor-devices"];
/system script add name="netdoctor-devices" policy=read,write,test source={
    :global ndDiscoverDevices do={
        :global ndScanRanges;
        :global ndScanTimeout;
        :global ndVendorForMac;
        :global ndDevices {};
        :global ndScanStatus {};
        :local seenMacs "";
        :local seenIps "";

        :foreach range in=$ndScanRanges do={
            :log info ("NetDoctor: scanning " . $range);
            :local rangeStatus "ok";
            :local foundInRange 0;

            :onerror scanError in={
                :local rows [/tool ip-scan address-range=$range duration=$ndScanTimeout as-value];
                :foreach row in=$rows do={
                    :local ip ($row->"address");
                    :local mac ($row->"mac-address");
                    :local hostname "";
                    :local source "ip-scan";
                    :if ([:typeof ($row->"dns")] != "nil") do={ :set hostname ($row->"dns") };
                    :if (($hostname = "") && ([:typeof ($row->"snmp")] != "nil")) do={ :set hostname ($row->"snmp") };
                    :if (($hostname = "") && ([:typeof ($row->"net-bios")] != "nil")) do={ :set hostname ($row->"net-bios") };
                    :if ($ip != "") do={
                        :local vendor "Unknown";
                        :if ($mac != "") do={ :set vendor [$ndVendorForMac macAddress=$mac] };
                        :local device {
                            "ip"=$ip;
                            "mac"=$mac;
                            "vendor"=$vendor;
                            "hostname"=$hostname;
                            "device_type"="";
                            "first_seen"=([/system clock get date] . " " . [/system clock get time]);
                            "source"=$source
                        };
                        :set ndDevices ($ndDevices, $device);
                        :set foundInRange ($foundInRange + 1);
                        :set seenIps ($seenIps . "," . $ip);
                        :if ($mac != "") do={ :set seenMacs ($seenMacs . "," . $mac) };
                    };
                };
            } do={
                :set rangeStatus ("error: " . $scanError);
                :log warning ("NetDoctor: scan failed for " . $range . ": " . $scanError);
            };

            :local statusRow {
                "range"=$range;
                "status"=$rangeStatus;
                "found"=$foundInRange
            };
            :set ndScanStatus ($ndScanStatus, $statusRow);
        };

        :foreach arpId in=[/ip arp find] do={
            :local ip [/ip arp get $arpId address];
            :local mac [/ip arp get $arpId mac-address];
            :if (($ip != "") && ($mac != "") && ([:find $seenMacs $mac] = nil) && ([:find $seenIps $ip] = nil)) do={
                :local vendor [$ndVendorForMac macAddress=$mac];
                :local device {
                    "ip"=$ip;
                    "mac"=$mac;
                    "vendor"=$vendor;
                    "hostname"="";
                    "device_type"="";
                    "first_seen"=([/system clock get date] . " " . [/system clock get time]);
                    "source"="arp"
                };
                :set ndDevices ($ndDevices, $device);
                :set seenMacs ($seenMacs . "," . $mac);
                :set seenIps ($seenIps . "," . $ip);
            };
        };

        :log info ("NetDoctor: discovery complete, devices found: " . [:len $ndDevices]);
        :return $ndDevices;
    };

    :log info "NetDoctor devices module loaded";
};
