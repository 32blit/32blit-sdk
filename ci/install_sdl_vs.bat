@ECHO OFF
IF NOT EXIST vs\sdl\include\SDL_net.h (
    curl -L https://github.com/libsdl-org/SDL/releases/download/release-2.28.5/SDL2-devel-2.28.5-VC.zip -o SDL2.zip
    curl -L https://github.com/libsdl-org/SDL_image/releases/download/release-2.8.12/SDL2_image-devel-2.8.12-VC.zip -o SDL2_image.zip
    curl -L https://github.com/libsdl-org/SDL_net/releases/download/release-2.2.0/SDL2_net-devel-2.2.0-VC.zip -o SDL2_net.zip

    tar -xf SDL2.zip -C vs\sdl
    tar -xf SDL2_image.zip -C vs\sdl
    tar -xf SDL2_net.zip -C vs\sdl

    REM move dirs up
    robocopy vs/sdl/SDL2-2.28.5/ vs/sdl /E
    robocopy vs/sdl/SDL2_image-2.8.12/ vs/sdl /E
    robocopy vs/sdl/SDL2_net-2.2.0/ vs/sdl /E

    exit /B 0
)
