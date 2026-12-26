TERMUX_PKG_HOMEPAGE="https://github.com/coin3d/pivy"
TERMUX_PKG_DESCRIPTION="Python bindings for Coin3D"
TERMUX_PKG_REPOLOGY_METADATA_CATEGORY="Python"
TERMUX_PKG_LICENSE="ISC"
TERMUX_PKG_LICENSE_FILE="LICENSE"
TERMUX_PKG_MAINTAINER="Gouranga Das Samrat <gouranga.das.khulna@gmail.com>"
TERMUX_PKG_VERSION="0.6.12"
TERMUX_PKG_SRCURL="https://github.com/coin3d/pivy/archive/refs/tags/${TERMUX_PKG_VERSION}.tar.gz"
TERMUX_PKG_SHA256=1b1d7108cda96dd685c652eeb3c879b51ab0ec0d92ab061955c458e61863be6c
TERMUX_PKG_DEPENDS="coin3d, libc++, python"
TERMUX_PKG_SETUP_PYTHON=true

termux_step_pre_configure() {
	TERMUX_PKG_EXTRA_CONFIGURE_ARGS+="
	-DPIVY_USE_SOQT=OFF
	-DSWIG_EXECUTABLE=/usr/bin/swig
	-DPython_EXECUTABLE=$(command -v python)
	-DPython_INCLUDE_DIR=$TERMUX_PREFIX/include/python$TERMUX_PYTHON_VERSION
	-DPython_LIBRARY=$TERMUX_PREFIX/lib/libpython$TERMUX_PYTHON_VERSION.so
	-DPIVY_Python_SITEARCH=$TERMUX_PREFIX/lib/python$TERMUX_PYTHON_VERSION/site-packages
	"
}
