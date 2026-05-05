*** Settings ***
Resource    ../resource/pages/loginPage.robot
Resource    ../resource/pages/logoutPage.robot
Resource    ../resource/pages/credenciais.robot

Test Setup       Abrir navegador
Test Teardown    Fechar Navegador

*** Test Cases ***

Fazer logout com sucesso
    Clicar para abrir 'Signup / Login'
    Preencher o campo email no login       ${LOGIN_EMAIL}
    Preencher o campo password no login    ${LOGIN_PASSWORD}
    Clicar no botão login
    Verificar login com sucesso
    Clicar no botão logout
    Verificar logout com sucesso