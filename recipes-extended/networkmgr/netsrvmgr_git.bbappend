DEPENDS += "avahi"
DEPENDS_remove = "authservice"

PACKAGECONFIG_remove = "lostfound"

#disable virtual interfaces by default.
CXXFLAGS += "-DNO_VIRTUAL_INTERFACES"

PNI_CONFIG_DISABLE_CONNECTIVITY_TEST = "true"
PNI_CONFIG_ALLOW_PNI_TO_DISABLE_WIFI = "false"

# Reference: https://rdkcentral.github.io/rdkservices/#/api/NetworkPlugin?id=setconnectivitytestendpoints
CONNECTIVITY_ENDPOINT_1 ?= "http://clients3.google.com/generate_204"

#add iarm-event-sender for ipclient profile
RDEPENDS_${PN}_append_ipclient = " iarm-event-sender"
