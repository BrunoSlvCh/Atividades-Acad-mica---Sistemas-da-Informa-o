chcp 65001
@echo off
color 0a


:inicio
set /a  cont=0
set /a chance=5
set /a numero=(%random% %%50) + 1
cls
set /p nome=Digite seu nome :

:sorteio
echo.
cls
echo ------------------------------------------------
echo         Adivinhe Numero entre 01 e 50
echo ------------------------------------------------
echo Seja Bem-Vindo! %nome%  %numero%
echo Tentativas: %cont%
echo ------------------------------------------------
echo [L] Listagem Geral de Jogadas
echo [E] Encerrar Programa
echo ================================================

:palpite
set /a cont=%cont% + 1
set /a chance=%chance% - 1
if /i %chance% LSS 1 (goto:acabou)
set /p palpite=Digite seu palpite ou Opcao :

if /i %palpite% == L (goto:listar)
if /i %palpite% == E (exit)
if /i %palpite% == %numero% (goto:acerto)
if /i %palpite% GTR %numero% (goto:menor)
if /i %palpite% LSS %numero% (goto:maior)

:acerto
cls
echo.
echo ---------------------------------------
echo Voce Acertou o numero com Sucesso !!!!
echo --------------------------------------
echo.
echo %date%  %time%  %cont%  %nome% >> numeros.txt
set /p resp=Deseja jogar novamente? [S/N] :
if /i %resp% == s (goto:sorteio) else (exit)

:menor
echo.
echo ---------------------------------------
echo numero e menor !!!!
echo --------------------------------------
echo.
goto:palpite


:maior
echo.
echo ---------------------------------------
echo Numero e maior !!!!
echo --------------------------------------
echo.
goto:palpite

:acabou
cls
echo.
echo ---------------------------------------
echo Voce acabou a chances
echo O Numero era: %numero%
echo --------------------------------------
echo.
set /p resp=Deseja jogar novamente? [S/N] :
if /i %resp% == s (goto:inicio) else (exit)


:listar
cls
echo.
echo ---------------------------------------------------------------------------------
echo                    Listagem Geral de Numeros 
echo ---------------------------------------------------------------------------------
echo DATA           HORA     Tentativas   NOME
echo ---------------------------------------------------------------------------------
type numeros.txt
echo ---------------------------------------------------------------------------------
echo.
pause
goto:inicio