#!/usr/bin/env bash
# Script para executar com encoding UTF-8 no Windows via cmd
cd "$(dirname "$0")"
cd ..
cmd.exe /c "chcp 65001 > nul && dub run"
