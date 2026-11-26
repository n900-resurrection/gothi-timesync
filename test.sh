TEST_NAME=gothi-timesync
need_pkg gothi-timesync
ok manifest test -f /opt/gothi/modules/timesync/module.json
contains module-found "Sync time (action)" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
contains no-failures "0 failed" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
# the commands of the manifest, as the user (gothi runs as the user): the root comes through sudo gainroot
contains info-is-a-date "20" sh -c 'su user -c "$(PYTHONPATH=/opt/gothi/lib python3 -W ignore -c "import json; print(json.load(open(\"/opt/gothi/modules/timesync/module.json\"))[\"info\"])")"'
contains sync-runs "ntp-sync:" sh -c 'su user -c "$(PYTHONPATH=/opt/gothi/lib python3 -W ignore -c "import json; print(json.load(open(\"/opt/gothi/modules/timesync/module.json\"))[\"run\"])")" 2>&1'
summary
