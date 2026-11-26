# gothi-timesync: a module for gothi (apps/n900-gothi) that sets the clock over NTP with ntp-sync (apps/ntp-sync). Targets and conventions: ../../mk/app.mk
override APP := gothi-timesync
VERSION ?= 0.1.0
include ../../mk/app.mk
