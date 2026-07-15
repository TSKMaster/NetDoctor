# NetDoctor Sprint 1 installer
# Upload the whole scripts directory to RouterOS, then run:
# /import file-name=scripts/install.rsc

:log info "NetDoctor: installing Sprint 1 scripts";

:onerror e in={ /import file-name="scripts/config.rsc" } do={ :error ("NetDoctor install failed: config.rsc: " . $e) };
:onerror e in={ /import file-name="scripts/modules/vendors.rsc" } do={ :error ("NetDoctor install failed: vendors.rsc: " . $e) };
:onerror e in={ /import file-name="scripts/modules/devices.rsc" } do={ :error ("NetDoctor install failed: devices.rsc: " . $e) };
:onerror e in={ /import file-name="scripts/modules/export.rsc" } do={ :error ("NetDoctor install failed: export.rsc: " . $e) };
:onerror e in={ /import file-name="scripts/modules/baseline.rsc" } do={ :error ("NetDoctor install failed: baseline.rsc: " . $e) };
:onerror e in={ /import file-name="scripts/modules/full-scan.rsc" } do={ :error ("NetDoctor install failed: full-scan.rsc: " . $e) };

:log info "NetDoctor: installation complete. Edit netdoctor-config if needed, then run netdoctor-create-baseline.";
:put "NetDoctor installed. Edit system script netdoctor-config if needed, then run netdoctor-create-baseline.";
