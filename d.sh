#!/usr/bin/env bash
set -e
gh release download V1 --pattern "libil2cpp.so" --pattern "global-metadata.dat"
curl -sL https://api.github.com/repos/Perfare/Il2CppDumper/releases/latest -o r.json
python3 -c "import json; print([a['browser_download_url'] for a in json.load(open('r.json'))['assets'] if 'net6' in a['name']][0])" > u.txt
curl -sL "$(cat u.txt)" -o d.zip
unzip -q d.zip -d d
mkdir -p out
DLL=$(find d -name "Il2CppDumper.dll" | head -1)
dotnet "$DLL" libil2cpp.so global-metadata.dat out/
