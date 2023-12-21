#
# If not stated otherwise in this file or this component's LICENSE file the
# following copyright and licenses apply:
#
# Copyright 2021 Liberty Global B.V.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

SUMMARY = "Websocket IP Player Multicast Adaptive Bit Rate API"
LICENSE = "Apache-2.0"
LIC_FILES_CHKSUM = "file://../LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"

DEPENDS = "mabr-agent-api websocket-ipplayer2-api websocket-ipplayer2-utils"

SRCREV = "${AUTOREV}"
SRC_URI  = "${CMF_GIT_ROOT}/components/opensource/mabr-agent;name=${BPN};protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};destsuffix=git/mabr-agent"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/websocket-ipplayer2-api;name=websocket-ipplayer2-api;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};destsuffix=git/websocket-ipplayer2-api"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/websocket-ipplayer2-utils;name=websocket-ipplayer2-utils;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};destsuffix=git/websocket-ipplayer2-utils"

SRCREV_FORMAT = "${BPN}"

S = "${WORKDIR}/git/mabr-agent/agent"
PV = "${RDK_RELEASE}+git${SRCPV}"

FILESEXTRAPATHS_prepend := "${THISDIR}/files-rdk:"

SRC_URI += "file://mabr-agent.service"

inherit pkgconfig cmake systemd coverity

EXTRA_OECMAKE += "-DBUILD_PC=1"
EXTRA_OECMAKE += "-DBUILD_RDK_REFERENCE=ON"

SYSTEMD_SERVICE_${PN} = "mabr-agent.service"

do_install_append() {
    install -D -p -m 0644 ${WORKDIR}/mabr-agent.service ${D}${systemd_unitdir}/system/mabr-agent.service
}
