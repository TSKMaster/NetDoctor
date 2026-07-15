# NetDoctor configuration script

/system script remove [find name="netdoctor-config"];
/system script add name="netdoctor-config" policy=read,write,test source={
    :global ndProjectVersion "0.1.0-sprint1";
    :global ndSiteName "test-object";
    :global ndDiagnosticInterface "ether2";
    :global ndTemporaryAddress "172.22.1.250/16";
    :global ndScanTimeout "20s";
    :global ndScanRanges {
        "172.22.1.1-172.22.1.254";
        "172.22.2.1-172.22.2.254";
        "172.22.3.1-172.22.3.254";
        "172.22.4.1-172.22.4.254";
        "172.22.5.1-172.22.5.254";
        "172.22.6.1-172.22.6.254";
        "172.22.7.1-172.22.7.254";
        "172.22.8.1-172.22.8.254";
        "172.22.9.1-172.22.9.254";
        "172.22.10.1-172.22.10.254";
        "172.22.11.1-172.22.11.254";
        "172.22.12.1-172.22.12.254";
        "172.22.13.1-172.22.13.254";
        "172.22.14.1-172.22.14.254"
    };
    :global ndApplyTemporaryAddress true;

    :log info ("NetDoctor config loaded for site " . $ndSiteName);
};
