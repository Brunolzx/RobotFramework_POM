*** Settings ***

Resource    commonPage.robot

*** Variables ***

# Formulário completo de registo
${RADIO_MR}             id=uniform-id_gender1
${RADIO_MRS}            id=uniform-id_gender2
${CAMPO_REG_PASSWORD}   css=[data-qa="password"]
${DIA}                  xpath=//select[@data-qa="days"]
${MES}                  xpath=//select[@data-qa="months"]
${ANO}                  xpath=//select[@data-qa="years"]
${NEWSLETTER}           id=newsletter
${OFERTAS}              id=optin
${FIRSTNAME}            css=[data-qa="first_name"]
${LASTNAME}             css=[data-qa="last_name"]
${MORADA}               css=[data-qa="address"]
${PAIS}                 css=[data-qa="country"]
${ESTADO}               css=[data-qa="state"]
${CIDADE}               css=[data-qa="city"]
${ZIPCODE}              css=[data-qa="zipcode"]
${TELEMOVEL}            css=[data-qa="mobile_number"]
${BTNCRIARCONTA}        css=[data-qa="create-account"]
${MSG_SUCESSO}          css=[data-qa="account-created"]

*** Keywords ***

Selecionar o título
    [Arguments]    ${titulo}=Mr
    IF    '${titulo}' == 'Mr'
        Wait Until Element Is Visible    ${RADIO_MR}     20s
        Click Element                    ${RADIO_MR}
    ELSE
        Wait Until Element Is Visible    ${RADIO_MRS}    20s
        Click Element                    ${RADIO_MRS}
    END

Preencher a password
    [Arguments]    ${password}=Teste1234!
    Wait Until Element Is Visible    ${CAMPO_REG_PASSWORD}    20s
    Click Element                    ${CAMPO_REG_PASSWORD}
    Input Text                       ${CAMPO_REG_PASSWORD}    ${password}

Selecionar a data de nascimento
    [Arguments]    ${valor_dia}=15    ${valor_mes}=October    ${valor_ano}=1993
    Wait Until Element Is Visible    ${DIA}    20s
    Select From List By Value        ${DIA}    ${valor_dia}
    Wait Until Element Is Visible    ${MES}    20s
    Select From List By Label        ${MES}    ${valor_mes}
    Wait Until Element Is Visible    ${ANO}    20s
    Select From List By Value        ${ANO}    ${valor_ano}

Subscrever newsletter
    Select Checkbox    ${NEWSLETTER}

Subscrever ofertas especiais
    Select Checkbox    ${OFERTAS}

Preencher dados pessoais
    [Arguments]    ${valor_firstname}=Bruno    ${valor_lastname}=Moreira
    Wait Until Element Is Visible    ${FIRSTNAME}    20s
    Input Text                       ${FIRSTNAME}    ${valor_firstname}
    Input Text                       ${LASTNAME}     ${valor_lastname}

Preencher morada
    [Arguments]    ${valor_morada}=Rua Portugal    ${valor_pais}=United States    ${valor_estado}=Alabama    ${valor_cidade}=New York    ${zip}=10001    ${valor_telemovel}=910000000
    Input Text                    ${MORADA}     ${valor_morada}
    Select From List By Label     ${PAIS}       ${valor_pais}
    Input Text                    ${ESTADO}     ${valor_estado}
    Input Text                    ${CIDADE}     ${valor_cidade}
    Input Text                    ${ZIPCODE}    ${zip}
    Input Text                    ${TELEMOVEL}  ${valor_telemovel}

Clicar em criar conta
    Click Button    ${BTNCRIARCONTA}

Verificar conta criada com sucesso
    Wait Until Element Is Visible    ${MSG_SUCESSO}    20s
    Element Text Should Be           ${MSG_SUCESSO}    ACCOUNT CREATED!
