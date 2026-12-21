Oahu Night Mod Studio — Native Built-In Lighting Mod (Zero ReShade)
Test Drive Unlimited 1 (PC) | Preset: Oahu Midnight
================================================================================

NO RESHADE REQUIRED
  Instead of post-process ReShade shaders or flat static .2db headlight
  stickers, this package builds a native 32-bit Direct3D 9 proxy (d3d9.dll)
  that injects real projected spotlight cones, volumetric raymarched shafts,
  inverse-square streetlamp pools, and wet-road GGX specular reflections
  directly inside TestDriveUnlimited.exe's render loop.

INCLUDED FILES
  tdu1_lights.ini                        Live runtime lighting config
  d3d9_proxy/tdu1_d3d9_lights.cpp        C++ Direct3D 9 proxy + HLSL SM3.0 rays
  d3d9_proxy/tdu1_d3d9.def               DLL export definition file
  d3d9_proxy/build_d3d9.bat              One-click local MSVC x86 build script
  d3d9_proxy/CMakeLists.txt              Optional CMake project
  .github/workflows/build_d3d9.yml       Zero-PC-software cloud build (GitHub)
  Vehicle_Assets/2DM_3DG_Headlight_Spec.txt  Fix flat sticker meshes in .bnk
  Euro/Bnk/FX/FRMIDNIGHT_Config.txt      Native weather-bank RGB/fog values
  TDU1_Native_Lights_Profile.json        Reloadable slider snapshot

OPTION A — GET A DRAG-AND-DROP d3d9.dll WITH ZERO PC SOFTWARE (RECOMMENDED)
  Because this web app cannot compile Windows .dll binaries directly inside a
  browser, use the included GitHub Actions workflow to build the real 32-bit
  d3d9.dll in the cloud (takes ~45 seconds, free, nothing installed on your PC):
  1. Create a new empty repository on github.com and upload the unzipped files
     (including the hidden .github/workflows/build_d3d9.yml folder).
  2. Open the repository's "Actions" tab -> click "Build TDU1 d3d9.dll (x86)".
  3. Download the artifact "TDU1_DragDrop_d3d9_NightMod.zip".
  4. Drag and drop BOTH files straight next to TestDriveUnlimited.exe:
         d3d9.dll
         tdu1_lights.ini

OPTION B — BUILD LOCALLY (IF YOU HAVE VISUAL STUDIO BUILD TOOLS)
  1. Open "x86 Native Tools Command Prompt for VS 2019/2022" (32-bit!).
  2. Navigate to d3d9_proxy\ and run:
         build_d3d9.bat
  3. Drag and drop d3d9.dll + tdu1_lights.ini next to TestDriveUnlimited.exe.

IN-GAME HOTKEYS
  - Press L    : Toggle Low Beams / High Beams
  - Press F10  : Hot-reload tdu1_lights.ini live while driving
  - Press F9   : Log vertex-shader 4x4 matrix slots to tdu1_lights_log.txt
                 (verify ViewProjConstSlot for v1.66A, v1.66B, Platinum, or
                  Project Paradise).

OPTIONAL NATIVE ASSET STEPS
  - Follow Vehicle_Assets/2DM_3DG_Headlight_Spec.txt to strip old flat
    ground-sticker quads from car .3dg meshes.
  - Apply Euro/Bnk/FX/FRMIDNIGHT_Config.txt to your backed-up Euro/Bnk/FX/
    weather bank via TDUMT or BNKFileEditor.

TO UNINSTALL
  Delete d3d9.dll and tdu1_lights.ini from your TDU1 folder.
