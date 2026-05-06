*** Settings ***
Resource    commonPage.robot

*** Variables ***
${CAMPO_EMAIL}      css=[data-qa="login-email"]
${CAMPO_PASSWORD}   css=[data-qa="login-password"]
${BTNLOGIN}         css=[data-qa="login-button"]
${MSG_ERRO}         css=.login-form p
${LOGGEDIN_USER}    xpath=//a[contains(text(),' Logged in as')]

*** Keywords ***

Preencher o campo email no login
    [Arguments]    ${email}=Bruno@techlife.pt
    Wait Until Element Is Visible    ${CAMPO_EMAIL}    20s
    Input Text    ${CAMPO_EMAIL}    ${email}

Preencher o campo password no login
    [Arguments]    ${password}=Teste1234!
    Wait Until Element Is Visible    ${CAMPO_PASSWORD}    20s
    Input Text    ${CAMPO_PASSWORD}    ${password}

Clicar no botão login
    Wait Until Element Is Visible    ${BTNLOGIN}    10s
    Click Button    ${BTNLOGIN}

Verificar login com sucesso
    Wait Until Element Is Visible    ${LOGGEDIN_USER}    20s
    Element Should Be Visible    ${LOGGEDIN_USER}

Verificar login sem sucesso
    Wait Until Element Is Visible    ${MSG_ERRO}    20s
    Location Should Contain          /login

Verificar permanece na página de login
    Location Should Contain          /login
    Page Should Not Contain Element  ${LOGGEDIN_USER}