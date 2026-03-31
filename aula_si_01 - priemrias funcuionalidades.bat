@echo off
title Aula 01 - Sistemas Informacao
color 0b
::Criar uma função
:inicio
cls
echo.
echo.
::Front-End
echo  _=-=-=-=MENU PRINCIPAL=-=-=-=_
echo [1] Calculadora
echo [2] Excel
echo [3] Navegar na Web
echo [4] Testar Conexao
echo [5] Gerenciar Arquivos
echo [6] Organizar Arquivos
echo [7] Pesquisar no Youtube
echo [E] Encerrar Script
echo \=-=-=-=-=-=-=-=-=-=-=-=-=-=-=/
set /p op= Digite a opcao:

::Escolha das Opcoes
if %op% == 1 (goto:calculo)
if %op% == 2 (goto:exel)
if %op% == 3 (goto:web)
if %op% == 4 (goto:conexao)
if %op% == 5 (goto:gerenciar)
if %op% == 6 (goto:organizar)
if /i %op% == 7 (goto:pesquisa)
if /i %op% == e (exit) else (
    echo.
    echo \=-=-=-=-=-=-=-=-=-=/
    echo OPÇÃO INVÁLIDA
    echo \=-=-=-=-=-=-=-=-=-=/
    echo.
    pause 
    goto:inicio
    ::Volta pro inicio
)

:calculo
start calc.exe
goto:inicio

:exel
start excel.exe
goto:inicio

:web
echo.
set /p site=Digite o endereco web:
start msedge.exe %site%
goto:inicio

:conexao 
echo.
set /p conexao=Digite o IP ou o endereco web :
ping %conexao% -title
goto:inicio

:gerenciar
echo.
set /p nome=Digite o nome do arquivo:
set /p qtde=Digite a quantidade de arquivo:
set /p tipo=digite o tipo de arquivo:
for /L %%n in (1,1,%qtde%) do (echo Fatec SCS > %nome%%%n.%tipo%)
echo.
echo  /=-=-=-=-=-=-=-=-=-=-=-=-=-=-=\
echo Arquivos gerados com sucesso!
echo  \=-=-=-=-=-=-=-=-=-=-=-=-=-=-=/
echo.
pause
goto:inicio

:organizar
echo.
set /p pasta=Digite o nome da pasta:
set /p tipo=digite o tipo de arquivo:
::criar uma pasta
md %pasta%
move C:\Users\Aluno\Desktop
echo.
echo /=-=-=-=-=-=-=-=-=-=-=-=-=-=-=\
echo Arquivos Organizados com sucesso
echo \=-=-=-=-=-=-=-=-=-=-=-=-=-=-=/
echo.
pause
goto:inicio

::Pesquisar um conteúno no Youtube
:pesquisa
echo.
set /p conteudo=Digite o conteudo a ser buscado: 
echo.
start msedge.exe https://www.youtube.com/results?search_query=%conteudo%
goto:inicio
