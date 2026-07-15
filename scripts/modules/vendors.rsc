# NetDoctor offline OUI vendor map

/system script remove [find name="netdoctor-vendors"];
/system script add name="netdoctor-vendors" policy=read,test source={
    :global ndVendorForMac do={
        :local mac [:toupper $macAddress];
        :if ([:len $mac] < 8) do={ :return "Unknown" };
        :local oui [:pick $mac 0 8];

        :if (($oui = "00:0C:42") || ($oui = "4C:5E:0C") || ($oui = "64:D1:54") || ($oui = "74:4D:28") || ($oui = "DC:2C:6E")) do={ :return "MikroTik" };
        :if (($oui = "00:23:63") || ($oui = "44:19:B6") || ($oui = "54:C4:15") || ($oui = "80:7C:62") || ($oui = "A4:14:37") || ($oui = "BC:AD:28")) do={ :return "Hikvision" };
        :if (($oui = "24:52:6A") || ($oui = "3C:E3:6B") || ($oui = "4C:11:BF") || ($oui = "90:02:A9") || ($oui = "B4:A3:82")) do={ :return "Dahua" };
        :if (($oui = "14:CC:20") || ($oui = "50:C7:BF") || ($oui = "54:AF:97") || ($oui = "A0:F3:C1") || ($oui = "C0:4A:00") || ($oui = "F4:F2:6D")) do={ :return "TP-Link" };
        :if (($oui = "04:18:D6") || ($oui = "24:A4:3C") || ($oui = "44:D9:E7") || ($oui = "68:72:51") || ($oui = "78:8A:20") || ($oui = "B4:FB:E4")) do={ :return "Ubiquiti" };
        :if (($oui = "00:1A:A1") || ($oui = "00:1B:54") || ($oui = "00:1E:13") || ($oui = "00:22:BD") || ($oui = "00:23:AB") || ($oui = "F0:29:29")) do={ :return "Cisco" };
        :if (($oui = "00:1B:78") || ($oui = "00:21:5A") || ($oui = "2C:41:38") || ($oui = "3C:D9:2B") || ($oui = "40:A8:F0") || ($oui = "D4:C9:EF")) do={ :return "HP" };
        :if (($oui = "00:14:22") || ($oui = "00:18:8B") || ($oui = "00:1C:23") || ($oui = "18:03:73") || ($oui = "B8:AC:6F") || ($oui = "D0:94:66")) do={ :return "Dell" };
        :if (($oui = "00:E0:4C") || ($oui = "14:75:90") || ($oui = "40:62:31") || ($oui = "58:69:6C") || ($oui = "C8:5B:76")) do={ :return "Ruijie" };

        :return "Unknown";
    };

    :log info "NetDoctor vendors module loaded";
};
