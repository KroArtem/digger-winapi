digger-winapi
=============

an unfinished implementation of digger using winapi

It doesn't have AI (just some basic function for opponents to stay on ground),
collected gold is counted but not displayed anywhere.

I do not plan to improve it anymore, as everything should be rewritten.
As I can imagine, everything should be saved in nodes, A* pathfinding algorithm
is needed for enemies, normal menu, level editor, highscores and so on and so forth.

### Build on Ubuntu

Install the Windows cross-compiler with `sudo apt-get install g++-mingw-w64-i686-posix`,
then run `sh build.sh` from the repository root. Edit sources in `Digger/`, not
the generated copies in `build/`. To play, run `digger.exe` on Windows with the
`build/` bitmap files in the working directory.
