chcp 65001
@echo off
color 0a
Title Sorteio
set /a  cont=0

:sorteio
cls
set /a cont=%cont% + 1
set /a numero=(%random% %%100) + 1
echo.
echo.
echo ╔══════════════════════════════════════════════╗
echo ║      ████    Sorteio de Números ████         ║
echo ║ Numero Sorteado : %numero%                   ║
echo ║ Qtd de sorteios : %cont%                     ║
echo ╚══════════════════════════════════════════════╝
set /p resp= Deseja sortear novamente? [S/N] :
if /i %resp% equ s (goto:sorteio) else (goto:exit)
