*** Settings ***

Resource    ../resource/pages/loginPage.robot
Resource    ../resource/pages/credenciais.robot

Test Setup       Abrir navegador
Test Teardown    Fechar Navegador

*** Test Cases ***

Fazer login com sucesso
    Clicar para abrir 'Signup / Login'
    Preencher o campo email no login       ${LOGIN_EMAIL}
    Preencher o campo password no login    ${LOGIN_PASSWORD}
    Clicar no botão login
    Verificar login com sucesso

Fazer login com credenciais erradas
    Clicar para abrir 'Signup / Login'
    Preencher o campo email no login       email_errado@teste.pt
    Preencher o campo password no login    passwordErrada123
    Clicar no botão login
    Verificar login sem sucesso

Fazer login com email em branco
    Clicar para abrir 'Signup / Login'
    Preencher o campo password no login    ${LOGIN_PASSWORD}
    Clicar no botão login
    Verificar permanece na página de login

Fazer login com password em branco
    Clicar para abrir 'Signup / Login'
    Preencher o campo email no login    ${LOGIN_EMAIL}
    Clicar no botão login
    Verificar permanece na página de login
