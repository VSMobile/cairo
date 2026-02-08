#!/bin/sh
rm build-crossfile
envsubst <crossfile >build-crossfile
export RELEASEFLAGS="-Dbuildtype=release -Db_lto=true -Db_lto_mode=thin -Dstrip=true"
meson setup "build-android" \
        --prefix=/tmp/cairo-$MESON_CPU_FAMILY \
        --cross-file "build-crossfile" \
            -Ddwrite=disabled \
            -Dfontconfig=enabled \
            -Dfreetype=enabled \
            -Dxcb=disabled \
            -Dxlib=disabled \
            -Dxlib-xcb=disabled \
            -Dtests=disabled \
            -Dglib=disabled \
            $RELEASEFLAGS \
       ..

ninja -C "build-android" install
