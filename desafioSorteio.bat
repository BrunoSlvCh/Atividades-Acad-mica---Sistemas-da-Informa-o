@echo off
chcp 65001
color 0a

:inicio
cls
set /a cont=0
set /a chance=5
set /a numero=(%random% %% 50) + 1
set /p nome=Digite seu nome: 

:sorteio
cls
echo ------------------------------------------------
echo           Adivinhe o Numero (01 a 50)
echo ------------------------------------------------
echo Jogador: %nome%
echo Tentativa numero: %cont%
echo Chances restantes: %chance%
echo %numero% (debug)
echo ------------------------------------------------
echo [L] Listagem Geral de Jogadas
echo [E] Encerrar Programa
echo ================================================
set /p palpite=Digite seu palpite ou Opcao: 

::=====================================================
if /i "%palpite%" == "L" (goto:listar)
if /i "%palpite%" == "E" (exit)

set /a cont=%cont% + 1

if %palpite% equ %numero% (goto:acerto)

set /a chance=%chance% - 1

if %chance% lss 1 (goto:acabou)

if %palpite% gtr %numero% (goto:menor)
if %palpite% lss %numero% (goto:maior)


::=====================================================
:menor
echo.
echo ---------------------------------------
echo O numero secreto e MENOR
echo ---------------------------------------
echo.
pause
goto:sorteio

:maior
echo.
echo ---------------------------------------
echo O numero secreto e MAIOR
echo ---------------------------------------
echo.
pause
goto:sorteio

:acerto
cls
echo.
echo =======================================
echo     PARABENS! VOCE ACERTOU!
echo =======================================
echo Numero Secreto: %numero%
echo Tentativas: %cont%
echo =======================================
echo.
echo %date%  %time%    Tentativas: %cont%    Nome: %nome% >> numeros.txt
set /p resp=Deseja jogar novamente? [S/N]: 
if /i %resp% == s (
    goto:inicio
) else (
    exit
)

:acabou
cls
echo.
echo =======================================
echo Voce ficou sem chances...
echo O Numero era: %numero%
echo =======================================
echo.
set /p resp=Deseja jogar novamente? [S/N]: 
if /i %resp% == S (
    goto:inicio
) else (
    exit
)

:listar
cls
echo.
echo ---------------------------------------------------------------------------------
echo                    Listagem Geral de Numeros 
echo ---------------------------------------------------------------------------------
echo DATA           HORA         Tentativas       NOME
echo ---------------------------------------------------------------------------------
type numeros.txt
echo ---------------------------------------------------------------------------------
echo.
pause
goto:inicio