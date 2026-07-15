# NetDoctor baseline builder and create-baseline entrypoint

/system script remove [find name="netdoctor-create-baseline"];
/system script add name="netdoctor-create-baseline" policy=read,write,test source={
    :log info "NetDoctor: baseline collection started";

    /system script run netdoctor-config;
    /system script run netdoctor-vendors;
    /system script run netdoctor-devices;
    /system script run netdoctor-export;

    :global ndProjectVersion;
    :global ndSiteName;
    :global ndDiagnosticInterface;
    :global ndTemporaryAddress;
    :global ndApplyTemporaryAddress;
    :global ndScanRanges;
    :global ndDiscoverDevices;
    :global ndExportBaseline;
    :global ndDevices;
    :global ndScanStatus;
    :global ndBaseline;

    :if ($ndApplyTemporaryAddress = true) do={
        :local existing [/ip address find comment="NetDoctor temporary address"];
        :if ([:len $existing] > 0) do={ /ip address remove $existing };
        :onerror addressError in={
            /ip address add address=$ndTemporaryAddress interface=$ndDiagnosticInterface comment="NetDoctor temporary address";
        } do={
            :log warning ("NetDoctor: failed to set temporary IP " . $ndTemporaryAddress . " on " . $ndDiagnosticInterface . ": " . $addressError);
        };
    };

    $ndDiscoverDevices;

    :local vendorSummary {};
    :local unknownVendors {};
    :foreach device in=$ndDevices do={
        :local vendor ($device->"vendor");
        :if ($vendor = "") do={ :set vendor "Unknown" };
        :local current 0;
        :if ([:typeof ($vendorSummary->$vendor)] != "nil") do={ :set current ($vendorSummary->$vendor) };
        :set ($vendorSummary->$vendor) ($current + 1);
        :if ($vendor = "Unknown") do={ :set unknownVendors ($unknownVendors, {"ip"=($device->"ip"); "mac"=($device->"mac")}) };
    };

    :local metadata {
        "project_version"=$ndProjectVersion;
        "site_name"=$ndSiteName;
        "scan_timestamp"=([/system clock get date] . " " . [/system clock get time]);
        "routeros_version"=[/system resource get version];
        "router_identity"=[/system identity get name];
        "diagnostic_interface"=$ndDiagnosticInterface;
        "scan_ranges"=$ndScanRanges
    };

    :set ndBaseline {
        "metadata"=$metadata;
        "devices"=$ndDevices;
        "vendors"=$vendorSummary;
        "unknown_vendors"=$unknownVendors;
        "scan_status"=$ndScanStatus
    };

    :local exported [$ndExportBaseline];
    :log info ("NetDoctor: baseline collection complete. JSON=" . ($exported->"json") . ", TXT=" . ($exported->"txt"));
    :put ("NetDoctor baseline complete. JSON=" . ($exported->"json") . ", TXT=" . ($exported->"txt"));
};
