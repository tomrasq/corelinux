# Building and installing X11

It's highly recommended that you follow a certain order for building X11, to avoid compilation errors and link properly the libraries and dependencies.

This is not exactly a comprehensive list of dependencies, just a quick guide in order to get things done.

Follows the package list, grouped by similarity.

## Group 1: Protocols & Stubs (No dependencies)

Foundational XML files, headers, and stubs required by everything else.

- xorgproto
- xcb-proto
- xtrans
- libpthread-stubs
- spirv-headers

## Group 2: Base System & Graphics Libraries

Non-X11 specific libraries that are heavily relied upon by the X server, input devices, and rendering pipelines.

- libpng
- expat
- freetype    (requires libpng)
- fontconfig  (requires freetype, expat)
- pixman      (required heavily by the X server)
- mtdev       (Multitouch base)
- libevdev    (Input base)
- libpciaccess
- libdrm      (requires libpciaccess)
- spirv-tools (requires spirv-headers)

## Group 3: Core X11 & XCB

Main protocol library (libX11).

- libXau     (requires xorgproto)
- libXdmcp   (requires xorgproto)
- libxcb     (requires xcb-proto, libXau, libXdmcp, libpthread-stubs)
- libX11     (requires xorgproto, xtrans, libxcb)
- libXext    (requires libX11)

## Group 4: X11 Extensions & Rendering

These extensions rely directly on libX11 and libXext.

- libXfixes
- libXrender
- libXft       (requires freetype, fontconfig, libXrender)
- libXrandr    (requires libXrender, libXext)
- libXi        (requires libXext, libXfixes)
- libXcursor   (requires libXrender, libXfixes)
- libXinerama  (requires libXext)
- libXxf86vm   (requires libXext)
- libxshmfence (requires xorgproto)

## Group 5: Legacy UI & Toolkits

The classic X toolkits required by legacy apps like xterm.

- libICE (requires xtrans)
- libSM  (requires libICE)
- libXt  (requires libSM, libX11)
- libXpm (requires libX11)
- libXmu (requires libXt, libXext)
- libXaw (requires libXmu, libXpm)

## Group 6: Fonts & Keyboard (XKB)

- libfontenc
- libXfont2         (requires freetype, libfontenc)
- xkeyboard-config
- libxkbfile        (requires libX11)
- libxkbcommon      (requires xkeyboard-config, libxcb)
- xkbcomp           (requires libxkbfile)

## Group 7: Advanced Graphics, GL, and Server Dependencies

- libinput     (requires mtdev, libevdev)
- spirv-trans  -- required to compiled llvm
- llvm         -- mesa requires it for iris driver because of libclc
- mesa         (requires libdrm, libX11, libXext, libXfixes, libxshmfence, spirv-tools)
- libglvnd     (requires mesa/GL headers)
- libepoxi     (requires mesa/EGL/GLES)
- libxcvt      (VESA CVT modelines generator for the X server)

## Group 8: The X Server & Drivers

The server requires almost everything built previously. The libinput driver must be built after the server because it links against the X server SDK headers.

- xlibre-xserver
- xf86-input-libinput (requires xlibre-xserver SDK headers and libinput)

The `xf86-input-libinput` package is absolutely REQUIRED in order to start the Xorg server.

If it's missing, Xorg will start but keyboard and mouse will be locked, preventing you from even leaving the X session (only a hard reset on power button can do it).

So right after compiling xlibre-xserver, compile and install `xf86-input-libinput` immediately after.


## Group 9: Applications & Utilities

- xrdb    (requires libXmu)
- xauth   (requires libXau, libXext, libXmu)
- xinit   (requires libX11)
- xterm   (requires libXaw, libXft)
