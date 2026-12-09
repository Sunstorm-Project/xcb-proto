PKG_CODE="SSTxcbp"
VERSION="1.17.0"
URL="https://xorg.freedesktop.org/archive/individual/proto/xcb-proto-1.17.0.tar.xz"
SHA256="2c1bacd2110f4799f74de6ebb714b94cf6f80fb112316b1219480fd22562148c"

build_xcb_proto() {
    banner "Building: xcb-proto ${VERSION}"
    local staging_destination="${STAGING}/xcb-proto"
    rm -rf "$staging_destination" "${WORK}/xcb-proto-${VERSION}"

    download "${URL}" "${SOURCES}/xcb-proto-${VERSION}.tar.xz"
    verify_sha256 "${SOURCES}/xcb-proto-${VERSION}.tar.xz" "${SHA256}"
    cd "$WORK" && tar xf "${SOURCES}/xcb-proto-${VERSION}.tar.xz"

    # xcb-proto is XML protocol descriptions + Python code generator.
    # No compiled code — just install the data files.
    std_cross_build xcb-proto "${WORK}/xcb-proto-${VERSION}" "$staging_destination"

    # Stage xcb-proto data for downstream (libxcb needs it)
    cp -r "${staging_destination}${PREFIX}/share"/xcb "${SYSROOT}${PREFIX}/share/" 2>/dev/null || true
    cp -r "${staging_destination}${PREFIX}/lib"/python* "${SYSROOT}${PREFIX}/lib/" 2>/dev/null || true
    mkdir -p "${SYSROOT}${PREFIX}/lib/pkgconfig"
    cp "${staging_destination}${PREFIX}/lib/pkgconfig"/xcb-proto.pc \
        "${SYSROOT}${PREFIX}/lib/pkgconfig/" 2>/dev/null || true
    # Also try share/pkgconfig (some versions install there)
    mkdir -p "${SYSROOT}${PREFIX}/share/pkgconfig"
    cp "${staging_destination}${PREFIX}/share/pkgconfig"/xcb-proto.pc \
        "${SYSROOT}${PREFIX}/share/pkgconfig/" 2>/dev/null || true

    pkg_staging "${PKG_CODE}" "${VERSION}" "${staging_destination}" "${PACKAGES_DIR}/xcb-proto"
}
