@echo off
title Aula 02 - SI
color 0a
:inicio
cls
echo.
echo.
echo ------------------------------------------------
echo           Gerenciamento de Clientes
echo ------------------------------------------------
echo [N] Novo Cliente
echo [L] Listagem Geral de Clientes
echo [C] Consulta de Clientes
echo [E] Encerrar Programa
echo ------------------------------------------------
::Entrada de dados pelo teclado
set /p op=Digite sua opcao :
::Condicionais
if /i %op% == n (goto:gravar)
if /i %op% == L (goto:listar)
if /i %op% == C (goto:consultar)
if /i %op% == E (exit) else (
    echo ====================
    echo Opcao Invalida
    echo ====================
    echo.
    pause
    goto:inicio
)

:gravar
cls
echo.
set /p cpf=Digite o CPF: 
set /p nome=Digite o Nome do Cliente: 
echo %date%  %time%  %cpf%  %nome% >> dados.txt
echo.
echo ---------------------------------------
echo Cliente Cadastrado com Sucesso !!!!
echo --------------------------------------
echo.
set /p resp=Deseja gravar novo cliente? [S/N] :
if /i %resp% == s (goto:gravar) else (goto:inicio)

:listar
cls
echo.
echo ---------------------------------------------------------------------------------
echo                    Listagem Geral de Clientes 
echo ---------------------------------------------------------------------------------
echo DATA           HORA     CPF DO Cliente   NOME: Cliente
echo ---------------------------------------------------------------------------------
type dados.txt
echo ---------------------------------------------------------------------------------
echo.
pause
goto:inicio

goto:consultar
cls
echo.
set /p buscar = Digite o CPF ou Nome  do Cliente:
echo. 
echo ---------------------------------------------------------------------------------
echo                          CONSULTA DE CLIENTES 
echo ---------------------------------------------------------------------------------
echo DATA           HORA     CPF DO Cliente   NOME: Cliente
echo ---------------------------------------------------------------------------------
Findstr /i "%buscar%" dados.txt
echo ---------------------------------------------------------------------------------
echo.
set /p resp=Deseja consultar novo cliente? [S/N] :
if /i %resp% equ s (goto:consultar) else (goto:inicio)
