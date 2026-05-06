*** Settings ***

Resource    ../resource/pages/registoLoginPage.robot
Resource    ../resource/pages/registoFormPage.robot
Resource    ../resource/pages/usuarios.robot
Resource    ../resource/pages/credenciais.robot

Test Setup       Abrir navegador
Test Teardown    Fechar Navegador

*** Test Cases ***

Fazer um registo com sucesso
    ${nome}    ${apelido}    ${email}    ${morada}    ${cidade}    ${estado}    ${zip}    ${telemovel}    Gerar dados de utilizador
    Clicar para abrir 'Signup / Login'
    Preencher o campo name no registo     ${nome}
    Preencher o campo email no registo    ${email}
    Clicar no botão signup
    Selecionar o título                   Mr
    Preencher a password                  Teste1234!
    Selecionar a data de nascimento       15    October    1993
    Subscrever newsletter
    Subscrever ofertas especiais
    Preencher dados pessoais              ${nome}      ${apelido}
    Preencher morada                      ${morada}    United States    ${estado}    ${cidade}    ${zip}    ${telemovel}
    Clicar em criar conta
    Verificar conta criada com sucesso

Fazer registo com email já existente
    Clicar para abrir 'Signup / Login'
    Preencher o campo name no registo
    Preencher o campo email no registo    ${LOGIN_EMAIL}
    Clicar no botão signup
    Verificar email já existente

Fazer registo com nome em branco
    Clicar para abrir 'Signup / Login'
    Preencher o campo email no registo
    Clicar no botão signup
    Verificar permanece na página de signup

Fazer registo com email em branco
    Clicar para abrir 'Signup / Login'
    Preencher o campo name no registo
    Clicar no botão signup
    Verificar permanece na página de signup
