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

DEPENDS = "websocket-ipplayer2-utils"

PROVIDES = "${PN}-dev"

SRCREV = "${AUTOREV}"
SRC_URI  = "${CMF_GIT_ROOT}/components/opensource/mabr-agent;name=${BPN};protocol=${CMF_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH}"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/websocket-ipplayer2-api;name=websocket-ipplayer2-api;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};destsuffix=websocket-ipplayer2-api"
SRC_URI += "${CMF_GIT_ROOT}/components/generic/websocket-ipplayer2-utils;name=websocket-ipplayer2-utils;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_MASTER_BRANCH};destsuffix=websocket-ipplayer2-utils"

SRCREV_FORMAT = "${BPN}"

S = "${WORKDIR}/git"
PV = "${RDK_RELEASE}+git${SRCPV}"

S = "${WORKDIR}/git/agent-api"

FILES_${PN}-dev += "${includedir}/mabr/api/*.h"

inherit pkgconfig cmake coverity

EXTRA_OECMAKE += "-DBUILD_PC=1"
EXTRA_OECMAKE += "-DBUILD_RDK_REFERENCE=ON"

SSTATE_SCAN_FILES += "*.cmake"
