# NetDoctor baseline export module

/system script remove [find name="netdoctor-export"];
/system script add name="netdoctor-export" policy=read,write,test source={
    :global ndSafeName do={
        :local value $name;
        :local out "";
        :for i from=0 to=([:len $value] - 1) do={
            :local ch [:pick $value $i ($i + 1)];
            :if (($ch = " ") || ($ch = "/") || ($ch = "\\") || ($ch = ":")) do={
                :set out ($out . "-");
            } else={
                :set out ($out . $ch);
            };
        };
        :return $out;
    };

    :global ndWriteFile do={
        :local targetName $fileName;
        :local body $contents;
        :if ([:len [/file find name=$targetName]] > 0) do={ /file remove [find name=$targetName] };
        /file print file=$targetName;
        :delay 500ms;
        :local createdName ($targetName . ".txt");
        :if ([:len [/file find name=$createdName]] > 0) do={ /file set [find name=$createdName] name=$targetName };
        /file set [find name=$targetName] contents=$body;
    };

    :global ndExportBaseline do={
        :global ndBaseline;
        :global ndSiteName;
        :global ndSafeName;
        :global ndWriteFile;

        :local stamp ([/system clock get date] . "-" . [/system clock get time]);
        :local safeSite [$ndSafeName name=$ndSiteName];
        :local safeStamp [$ndSafeName name=$stamp];
        :local baseName ("baseline-" . $safeSite . "-" . $safeStamp);
        :local jsonFile ($baseName . ".json");
        :local txtFile ($baseName . ".txt");

        :local json [:serialize value=$ndBaseline to=json options=json.pretty,json.no-string-conversion];
        :local txt ("NetDoctor Baseline\r\n");
        :set txt ($txt . "Site: " . ($ndBaseline->"metadata"->"site_name") . "\r\n");
        :set txt ($txt . "Timestamp: " . ($ndBaseline->"metadata"->"scan_timestamp") . "\r\n");
        :set txt ($txt . "RouterOS: " . ($ndBaseline->"metadata"->"routeros_version") . "\r\n");
        :set txt ($txt . "Router identity: " . ($ndBaseline->"metadata"->"router_identity") . "\r\n");
        :set txt ($txt . "Interface: " . ($ndBaseline->"metadata"->"diagnostic_interface") . "\r\n");
        :set txt ($txt . "Scan ranges: " . [:tostr ($ndBaseline->"metadata"->"scan_ranges")] . "\r\n");
        :set txt ($txt . "Devices total: " . [:len ($ndBaseline->"devices")] . "\r\n\r\n");
        :set txt ($txt . "IP\tMAC\tVendor\tHostname\tDevice Type\tFirst Seen\tSource\r\n");

        :foreach device in=($ndBaseline->"devices") do={
            :set txt ($txt . ($device->"ip") . "\t" . ($device->"mac") . "\t" . ($device->"vendor") . "\t" . ($device->"hostname") . "\t" . ($device->"device_type") . "\t" . ($device->"first_seen") . "\t" . ($device->"source") . "\r\n");
        };

        :set txt ($txt . "\r\nVendor summary\r\n");
        :foreach vendor,count in=($ndBaseline->"vendors") do={
            :set txt ($txt . $vendor . ": " . $count . "\r\n");
        };

        :set txt ($txt . "\r\nUnknown vendors\r\n");
        :foreach unknown in=($ndBaseline->"unknown_vendors") do={
            :set txt ($txt . ($unknown->"ip") . "\t" . ($unknown->"mac") . "\r\n");
        };

        $ndWriteFile fileName=$jsonFile contents=$json;
        $ndWriteFile fileName=$txtFile contents=$txt;

        :local exportInfo {"json"=$jsonFile; "txt"=$txtFile};
        :log info ("NetDoctor: exported " . $jsonFile . " and " . $txtFile);
        :return $exportInfo;
    };

    :log info "NetDoctor export module loaded";
};
