#!/bin/bash
# shellcheck disable=SC2086

# ---------------------------------------------------------------------------------------
# extensions_tideways_prepare() - Prepare the system for this extension
#
# @return List of packages
#
extensions_tideways_prepare() {
    echo ""
}

# ---------------------------------------------------------------------------------------
# extensions_tideways_build_packages() - List package names only needed during build time
#
# @return List of packages
#
extensions_tideways_build_packages() {
    local packages="
    "
    echo $packages
}

# ---------------------------------------------------------------------------------------
# extensions_tideways_runtime_packages() - List package names needed during runtime
#
# @return List of packages
#
extensions_tideways_runtime_packages() {
    local packages="
    "
    echo $packages
}

# ---------------------------------------------------------------------------------------
# extensions_tideways_url() - Returns the URL leading to the archive with the binaries
#
# Tideways is not open source, the archive contains pre-compiled extensions for all
# supported PHP versions. Latest version: https://tideways.com/profiler/downloads
#
# @return string
#
extensions_tideways_url() {
    local -r version="5.48.0"
    local architecture

    case "$(uname -m)" in
    x86_64)
        architecture="x86_64"
        ;;
    aarch64 | arm64)
        architecture="arm64"
        ;;
    *)
        # Without a URL nothing is downloaded and extensions_tideways_install() fails
        return
        ;;
    esac

    echo "https://tideways.s3.amazonaws.com/extension/${version}/tideways-php-${version}-${architecture}.tar.gz"
}

# ---------------------------------------------------------------------------------------
# extensions_tideways_configure_arguments() - Returns additional configure arguments
#
# @return string
#
extensions_tideways_configure_arguments() {
    echo ""
}

# ---------------------------------------------------------------------------------------
# extensions_tideways_install() - Install the pre-compiled extension
#
# If this function exists, it is called instead of compiling the extension. The module is
# also copied to "modules", where the build script looks for modules to write to the
# ini-file.
#
# @global PHP_VERSION
# @arg Directory containing the extracted archive
# @return void
#
extensions_tideways_install() {
    local -r source_dir="${1:-missing source directory}"
    local -r module="${source_dir}/tideways-php-${PHP_VERSION%.*}.so"

    if [[ ! -f "${module}" ]]; then
        error "🔌 tideways: No pre-compiled extension found for PHP ${PHP_VERSION} on $(uname -m)"
        exit 1
    fi

    install -D -m 0755 "${module}" "${source_dir}/modules/tideways.so"
    install -D -m 0755 "${module}" "$(php-config --extension-dir)/tideways.so"
}
