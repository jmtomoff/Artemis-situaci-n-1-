@echo off
echo Compilando el simulador Artemis...
gcc -Wall -Wextra -std=c99 main.c simulador.c validaciones.c -o artemis -lm
if errorlevel 1 (
    echo.
    echo ERROR: la compilacion fallo. Revise los mensajes de arriba.
    exit /b 1
)
echo.
echo Compilacion exitosa. Para ejecutar: .\artemis.exe