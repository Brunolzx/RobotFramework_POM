*** Settings ***

Library    SeleniumLibrary

*** Variables ***

${URL}                  https://www.automationexercise.com/
${BROWSER}              chrome
${HEADER}               id=header
${CONSENTIR}            xpath=//button[@aria-label="Consentir"]
${BTN_FECHAR_ANUNCIO}   id=dismiss-button

*** Keywords ***

Abrir navegador
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Aceitar os termos

Fechar Navegador
    Close All Browsers

Aceitar os termos
    ${resultado}    Run Keyword And Ignore Error    Wait Until Element Is Visible    ${CONSENTIR}    5s
    IF    '${resultado[0]}' == 'PASS'    Click Button    ${CONSENTIR}

Fechar anúncio se existir
    # O anúncio está dentro de um iframe do Google — é necessário entrar no iframe antes de clicar
    ${resultado}    Run Keyword And Ignore Error    Select Frame    name=google_vignette
    IF    '${resultado[0]}' == 'PASS'
        Run Keyword And Ignore Error    Click Element    ${BTN_FECHAR_ANUNCIO}
        Unselect Frame
    END

Clicar para abrir '${menu}'
    Wait Until Element Is Visible    ${HEADER}    20s
    Click Element    xpath=//a[normalize-space(text())='${menu}']
