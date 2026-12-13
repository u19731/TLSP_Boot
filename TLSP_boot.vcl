<html>
<body>
<pre>
<h1>Build Log</h1>
<h3>
--------------------Configuration: TLSP_boot - Win32 (WCE emulator) Release--------------------
</h3>
<h3>Command Lines</h3>
Creating temporary file "C:\DOCUME~1\Admin\LOCALS~1\Temp\RSPAA.tmp" with contents
[
/nologo /W3 /D _WIN32_WCE=420 /D "WIN32_PLATFORM_WFSP=200" /D "_i386_" /D UNDER_CE=420 /D "i_386_" /D "UNICODE" /D "_UNICODE" /D "_X86_" /D "x86" /D "NDEBUG" /Fp"emulatorRel/TLSP_boot.pch" /YX /Fo"emulatorRel/" /Gs8192 /GF /O2 /c 
"C:\Documents and Settings\Admin\My Documents\Palm OS Desktop\TLSP_boot\tlsp_boot.c"
]
Creating command line "cl.exe @C:\DOCUME~1\Admin\LOCALS~1\Temp\RSPAA.tmp" 
Creating temporary file "C:\DOCUME~1\Admin\LOCALS~1\Temp\RSPAB.tmp" with contents
[
commctrl.lib coredll.lib corelibc.lib aygshell.lib /nologo /base:"0x00010000" /stack:0x10000,0x1000 /entry:"WinMainCRTStartup" /incremental:no /pdb:"emulatorRel/TLSP_boot.pdb" /nodefaultlib:"OLDNAMES.lib" /nodefaultlib:libc.lib /nodefaultlib:libcd.lib /nodefaultlib:libcmt.lib /nodefaultlib:libcmtd.lib /nodefaultlib:msvcrt.lib /nodefaultlib:msvcrtd.lib /out:"emulatorRel/TLSP_boot.exe" /subsystem:windowsce,4.20 /MACHINE:IX86 
".\emulatorRel\tlsp_boot.obj"
]
Creating command line "link.exe @C:\DOCUME~1\Admin\LOCALS~1\Temp\RSPAB.tmp"
<h3>Output Window</h3>
Compiling...
tlsp_boot.c
Linking...
Signing C:\Documents and Settings\Admin\My Documents\Palm OS Desktop\TLSP_boot\emulatorRel\TLSP_boot.exe
Warning: This file is signed, but not timestamped.
Succeeded




<h3>Results</h3>
TLSP_boot.exe - 0 error(s), 0 warning(s)
</pre>
</body>
</html>
