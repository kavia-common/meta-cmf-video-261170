LIC_FILES_CHKSUM = "file://LICENSE;md5=175792518e4ac015ab6696d16c4f607e"

do_install_prepend() {
    install -m 0644 ${S}/include/audioCapture/*.h ${S}/include/
}
