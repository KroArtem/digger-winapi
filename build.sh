#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p build
cp Digger/main.cpp Digger/App.cpp Digger/Win.cpp Digger/GfxWin.cpp Digger/bmp.cpp Digger/*.h build/
iconv -f UTF-16 -t UTF-8 Digger/resource.h > build/resource.h
iconv -f UTF-16 -t UTF-8 Digger/digger_menu.rc > build/digger_menu.rc
cp Digger/digger_solution/digger_solution/*.bmp build/
cd build
i686-w64-mingw32-windres -DID_AWESOMEMENU_NEWDIG=ID_MENU_NEWDIG -DID_AWESOMEMENU_EXIT=ID_MENU_EXIT digger_menu.rc -O coff -o menu.o
i686-w64-mingw32-g++ -g -static -mwindows main.cpp App.cpp Win.cpp GfxWin.cpp bmp.cpp menu.o -lgdi32 -o digger.exe