#!/bin/bash
# Builds dist/Abyssal-PortMaster.zip from the "port" folder.
set -e
cd "$(dirname "$0")"
mkdir -p dist
rm -f dist/Abyssal-PortMaster.zip
(cd port && zip -r ../dist/Abyssal-PortMaster.zip . -x '*.DS_Store')
echo "Built dist/Abyssal-PortMaster.zip"
