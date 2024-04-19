do_install_append() {
    cp -rf ${WORKDIR}/build/libbrotlienc.so* ${D}${libdir}/
}
