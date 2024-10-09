FILESEXTRAPATHS_prepend := "${THISDIR}/wpeframework:"

SRC_URI_remove = "git://github.com/rdkcentral/ThunderInterfaces.git;protocol=git;branch=R4_4;name=wpeframework-interfaces"
SRC_URI += "git://github.com/rdkcentral/ThunderInterfaces.git;protocol=https;branch=R4_4;name=wpeframework-interfaces"

#Thunder4 TODO(rebased the patches for thunder4.2)
SRC_URI += "file://dtv_outofprocess-R4_4.patch"
SRC_URI += "file://dtv_rdkdev-677-R4.patch"
SRC_URI += "file://0001-Adding_missing_VA_make_type_manufacturer_DeviceInfo_R4_4.patch"
SRC_URI += "file://0002-Add-ISystemMode-IDeviceOptimizeStateActivator-interfaces.patch"
SRC_URI += "file://0001-AMLS905X4-1698-kirkstone_entry_is_missing_in_YoctoType.patch"
