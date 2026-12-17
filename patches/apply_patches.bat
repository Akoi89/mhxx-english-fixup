@echo off
setlocal
rem Apply the xdelta patch to the decrypted official MHXX update (CTR-U-AGQJ, v4.8.0).
rem   apply_patches.bat "<official update>-decrypted.cia"
rem or drag the decrypted file onto this .bat. It asks for 60 or 30 fps.
rem Output: the fixed English update .cia, written next to this file.
set "HERE=%~dp0"
if "%~1"=="" (
  echo Usage: apply_patches.bat "<decrypted official update .cia>"
  echo Or drag the decrypted file onto this .bat.
  pause
  exit /b 1
)
echo Source: "%~1"
echo.
echo 6 = 60 fps, as klark231's patch
echo 3 = 30 fps, as Capcom shipped it
choice /c 63 /n /m "Frame rate? Press 6 or 3: "
if errorlevel 2 (
  set "PATCH=official_v4.8.0_to_fixup1_30fps"
  set "OUTNAME=MHXX_English_V3.1_fixup1_30fps.cia"
) else (
  set "PATCH=official_v4.8.0_to_fixup1_60fps"
  set "OUTNAME=MHXX_English_V3.1_fixup1_60fps.cia"
)
if not exist "%HERE%%PATCH%.xdelta" (
  echo %PATCH%.xdelta is not next to this .bat. Put both .xdelta files from the release in this folder.
  goto fail
)
echo Patch:  %PATCH%.xdelta
echo.
echo Patching (a few seconds)...
"%HERE%xdelta3.exe" -d -f -s "%~1" "%HERE%%PATCH%.xdelta" "%HERE%%OUTNAME%"
if errorlevel 1 goto fail
echo.
echo Done. Check %OUTNAME% against the SHA-256 in README.md, then install it with FBI.
pause
exit /b 0
:fail
echo.
echo The patch did not apply. The usual cause: the update was decrypted or trimmed by GodMode9, which gives a
echo file of the right size with different bytes. Dump the update as an encrypted CIA and decrypt it on the PC
echo with the Batch CIA 3DS Decryptor, as README.md explains. A file of the right size can still be the wrong one.
pause
exit /b 1
