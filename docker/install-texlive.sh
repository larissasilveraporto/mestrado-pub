#!/bin/sh

# Download installation script
mkdir install-tl
curl -sL http://mirror.ctan.org/systems/texlive/tlnet/install-tl-unx.tar.gz | tar zxf - -C install-tl --strip-components 1

# Install TeX Live
echo "selected_scheme scheme-basic" > install-tl/profile
echo "TEXDIR /usr/local/texlive/texdir" >> install-tl/profile
echo "binary_x86_64-linuxmusl 1" >> install-tl/profile
./install-tl/install-tl -profile ./install-tl/profile

# Cleanup installation artifacts
rm -rf ./install-tl ./install-tl-unx.tar.gz
