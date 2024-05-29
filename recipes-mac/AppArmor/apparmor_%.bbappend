FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}:"

S = "${WORKDIR}/git"

SRC_URI += "${CMF_GIT_ROOT}/rdk/components/generic/apparmor_profiles;protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/apparmor-generic;name=apparmor-generic"

SRCREV_apparmor-generic = "${AUTOREV}"

PACKAGE_BEFORE_PN += "${PN}-optimized"

python __anonymous() {
    machine_image_name = d.getVar('MACHINE')
    if 'raspberrypi' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'rpi4')
    elif 'blade' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'blade')
    elif 'mediabox' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'mediabox')
    elif 'ah212' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'ah212')
    elif 'at301' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'at301')
    elif 'hp44h' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'hp44h')
    elif 'brcm972180hbc' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'brcm972180hbc')
    elif 'brcm972126ott' in machine_image_name:
        d.setVar('APPARMOR_PLATFORM_PROFILE', 'brcm972126OTT')
}

SRC_URI += "${CMF_GIT_ROOT}/rdk/components/platform/apparmor_profiles/${APPARMOR_PLATFORM_PROFILE};protocol=${RDK_GIT_PROTOCOL};branch=${CMF_GIT_BRANCH};destsuffix=git/apparmor-platform;name=apparmor-platform"

SRCREV_apparmor-platform = "${AUTOREV}"

SRCREV_FORMAT = "apparmor-generic_apparmor-platform"

do_install_append () {
    if [ ! -d ${D}/etc/apparmor.d/ ]; then
        mkdir ${D}/etc/apparmor.d/
    fi

    install -d ${D}${sysconfdir}/apparmor/caps
    install -m 0555 ${S}/apparmor-generic/rdkv/apparmor_parse.sh ${D}${sysconfdir}/apparmor/
    install -m 0555 ${S}/apparmor-generic/rdkv/default ${D}${sysconfdir}/apparmor/caps/
    install -m 0644 ${S}/apparmor-generic/rdkv/apparmor.service ${D}${systemd_system_unitdir}/apparmor.service

    # Installing apparmor profiles by combining generic and platform profiles
    for i in ${S}/apparmor-generic/rdkv/generic_profiles/*; do
        name=$(basename "$i")

        if [  -e "${S}/apparmor-platform/platform_profiles/$name" ]; then
            # If a profile with the same name is found on the platform, merge the generic profile with the platform-specific profile.
            sed -i -e :a -e '/^\n*$/{$d;N;ba' -e '}' ${S}/apparmor-generic/rdkv/generic_profiles/$name    # remove all trailing new lines
            sed -i '$ d' ${S}/apparmor-generic/rdkv/generic_profiles/$name    # remove the enclosing '}' from generic profile
            sed -i '1d' ${S}/apparmor-platform/platform_profiles/$name    # remove first line from platform profile
            cat ${S}/apparmor-generic/rdkv/generic_profiles/$name ${S}/apparmor-platform/platform_profiles/$name > ${D}${sysconfdir}/apparmor.d/$name    #combine
        else
            # If a profile with the same name does not exist on the platform, resort to using the generic profile.
            cat ${S}/apparmor-generic/rdkv/generic_profiles/$name > ${D}${sysconfdir}/apparmor.d/$name
        fi
    done

    # Merge generic and platform-specific AppArmor profiles by eliminating any duplicate entries and allowing platform profile to override.
    cat ${S}/apparmor-generic/rdkv/apparmor_generic_profile ${S}/apparmor-platform/apparmor_platform_profile | awk -F: '{a[$1]=$0} END{for (i in a)print a[i]}' > ${D}${sysconfdir}/apparmor/apparmor_defaults

}

FILES_${PN}-optimized = "${sysconfdir}/apparmor/parser.conf\
                         ${sysconfdir}/apparmor/subdomain.conf \
                         ${sysconfdir}/init.d/apparmor \
                         ${base_libdir}/apparmor/functions \
                         ${base_libdir}/apparmor/rc.apparmor.functions \
                         ${bindir}/aa-enabled \
                         ${bindir}/aa-exec"
