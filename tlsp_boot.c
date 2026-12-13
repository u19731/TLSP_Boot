#include <windows.h>

#define SRC_CFG   TEXT("\\Storage Card\\Program Files\\TLSP\\tlsp.cfg")
#define DST_CFG   TEXT("\\tlsp.cfg")
#define APP_EXE   TEXT("\\Storage Card\\Program Files\\TLSP\\tlsp.exe")

int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPTSTR lpCmdLine, int nCmdShow) {
    PROCESS_INFORMATION pi;
    STARTUPINFO si;

    UNREFERENCED_PARAMETER(hInstance);
    UNREFERENCED_PARAMETER(hPrevInstance);
    UNREFERENCED_PARAMETER(lpCmdLine);
    UNREFERENCED_PARAMETER(nCmdShow);

    /* FALSE = overwrite existing \tlsp.cfg if present */
    if (!CopyFile(SRC_CFG, DST_CFG, FALSE)) {
        DWORD err = GetLastError();
        TCHAR msg[128];
        wsprintf(msg, TEXT("Failed to copy tlsp.cfg (Error %lu)."), err);
        MessageBox(NULL, msg, TEXT("TLSP Launcher"), MB_OK | MB_ICONERROR);
        return 1;
    }

    ZeroMemory(&si, sizeof(si));
    si.cb = sizeof(si);
    ZeroMemory(&pi, sizeof(pi));

    if (!CreateProcess(APP_EXE, NULL, NULL, NULL, FALSE, 0, NULL, NULL, &si, &pi)) {
        DWORD err = GetLastError();
        TCHAR msg[160];
        wsprintf(msg, TEXT("Failed to launch tlsp.exe (Error %lu)."), err);
        MessageBox(NULL, msg, TEXT("TLSP Launcher"), MB_OK | MB_ICONERROR);
        return 2;
    }

    CloseHandle(pi.hProcess);
    CloseHandle(pi.hThread);
    return 0;
}