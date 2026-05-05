*** Settings ***
Resource    commonPage.robot

*** Variables ***
${BTNLOGOUT}        xpath=//a[normalize-space(text())='Logout']
${LOGIN_PAGE}       css=.login-form

*** Keywords ***

Clicar no botão logout
    Wait Until Element Is Visible    ${BTNLOGOUT}    20s
    Click Element    ${BTNLOGOUT}

Verificar logout com sucesso
    Wait Until Element Is Visible    ${LOGIN_PAGE}    20s
    Element Should Be Visible        ${LOGIN_PAGE}
