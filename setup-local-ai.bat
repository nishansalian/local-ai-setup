@echo off
title Local AI + GitHub Setup
color 0B

echo === 1. Installing Git, GitHub CLI, VS Code, and Ollama ===
winget install --id Git.Git -e --accept-source-agreements --accept-package-agreements
winget install --id GitHub.cli -e --accept-source-agreements --accept-package-agreements
winget install --id Microsoft.VisualStudioCode -e --accept-source-agreements --accept-package-agreements
winget install --id Ollama.Ollama -e --accept-source-agreements --accept-package-agreements

echo.
echo === 2. Installing Continue AI Extension in VS Code ===
if exist "%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd" (
    call "%LOCALAPPDATA%\Programs\Microsoft VS Code\bin\code.cmd" --install-extension Continue.continue
) else (
    call code --install-extension Continue.continue
)

echo.
echo === 3. Downloading Qwen 2.5 Coder 7B (~4.7 GB) ===
if exist "%LOCALAPPDATA%\Programs\Ollama\ollama.exe" (
    "%LOCALAPPDATA%\Programs\Ollama\ollama.exe" pull qwen2.5-coder:7b
) else (
    ollama pull qwen2.5-coder:7b
)

echo.
echo === SETUP COMPLETE! ===
echo Next steps:
echo 1. Open a new Terminal and run: gh auth login
echo 2. Open VS Code, click the Continue icon on the left, and pick Ollama -^> qwen2.5-coder:7b
echo.
pause
