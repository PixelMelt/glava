#!/usr/bin/env bash

set -e
GLAD_GEN="${1:-c}"

if [ ! -e glad/glad/__init__.py ]; then
    echo "error: the 'glad' submodule is not checked out." >&2
    echo "       run: git submodule update --init glad" >&2
    exit 1
fi

pushd glad
"${PYTHON:-python3}" -m glad --generator=${GLAD_GEN} --extensions=GL_EXT_framebuffer_multisample,GL_EXT_texture_filter_anisotropic,GL_NV_texture_barrier --local-files --out-path=.
popd
cp glad/*.h glava/
cp glad/glad.c glava/
