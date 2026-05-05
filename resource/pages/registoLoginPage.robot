*** Settings ***
Resource    commonPage.robot

*** Variables ***

${REGISTONOME}          css=[data-qa="signup-name"]
${REGISTOEMAIL}         css=[data-qa="signup-email"]
${BTNSIGNUP}            css=[data-qa="signup-button"]
${MSG_EMAIL_EXISTENTE}  css=.signup-form p

*** Keywords ***

Preencher o campo name no registo
    [Arguments]    ${nome}=Bruno
    Wait Until Element Is Visible    ${REGISTONOME}    20s
    Input Text                       ${REGISTONOME}    ${nome}

Preencher o campo email no registo
    [Arguments]    ${email}=Bruno@techlife.pt
    Wait Until Element Is Visible    ${REGISTOEMAIL}    20s
    Input Text                       ${REGISTOEMAIL}    ${email}

Clicar no botão signup
    Wait Until Element Is Visible    ${BTNSIGNUP}    10s
    Click Button                     ${BTNSIGNUP}

Verificar email já existente
    Wait Until Element Is Visible    ${MSG_EMAIL_EXISTENTE}    20s
    Element Should Be Visible        ${MSG_EMAIL_EXISTENTE}

Verificar permanece na página de signup
    Element Should Be Visible    ${BTNSIGNUP}