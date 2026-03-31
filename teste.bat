@echo off
title Teste 
color 0b

echo.
echo ==================
echo SISTEMA RESTRITO
echo ==================
echo.
echo.

:bloqueado
set /p senha=DIGITE A SENHA DE ACESSO:

if %senha% == 123 (goto:inicio)
if %senha% == "" (goto:bloqueado) else (
echo.
echo Acesso Negago!
goto:bloqueado
)

:inicio
cls
echo.

echo ==================
echo ACESSO CONSEDIDO!
echo.==================
echo.
echo ===================
echo   MENU DE OPCOES
echo ===================
echo.
echo [1]Abir o Exel
echo [2]Abrir o Word
echo [3]Pesquisa na Web
echo [4]Abrir Calculadora
echo [5]Testar Concexao
echo [6]Abiri Bloco de Notas
echo [7]Pesquisar no Youtube
echo [E]Encerrar Arquivo
echo.
echo ==================
set /p op=Digite uma OPCAO:

if %op% == 1 (goto:excel)
if %op% == 3 (goto:web)
if %op% == 4 (goto:calcule)
if %op% == 5 (goto:conexao)
if %op% == 6 (goto:notas)
if %op% == 2 (goto:word)
if /i %op% == 7 (goto:pesquisa-yt)
if /i %op% == e (exit) else (
    echo.
    echo ===============
    echo OPCAO INVALIDA!
    echo ===============
    pause
    goto:inicio
)
:calcule
start calc.exe
goto:inicio

:excel
start excel.exe
goto:inicio

:notas
start notepad.exe
echo vc aburiu o bolco de notas
goto:inicio

:web
echo.
set /p site=Digite A URL DO SITE:
start msedge.exe %site%
goto:inicio

:conexao 
echo.
set /p conexao=Digite o IP
ping %conexao% -title
goto:inicio

:word
start winword.exe
goto:inicio

:pesquisa-yt
echo.
set /p conteudo=DIGITE O CONTEUDO A SER BUSCADO: 
echo.
start msedge https://www.youtube.com/results?search_query=%conteudo%
goto:inicio





