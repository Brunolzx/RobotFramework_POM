*** Settings ***

Resource    commonPage.robot

*** Variables ***

${TABELA_CARRINHO}       css=#cart_info_table
${PRODUTO_CARRINHO}      css=.cart_description h4 a
${BTN_REMOVER_PRODUTO}   css=a.cart_quantity_delete
${MSG_CARRINHO_VAZIO}    xpath=//b[text()='Cart is empty!']
${QUANTIDADE_PRODUTO}    css=.cart_quantity button

*** Keywords ***

Verificar produto adicionado ao carrinho
    Wait Until Element Is Visible    ${TABELA_CARRINHO}    20s
    Element Should Be Visible        ${PRODUTO_CARRINHO}

Remover produto do carrinho
    Wait Until Element Is Visible    ${BTN_REMOVER_PRODUTO}    20s
    Click Element                    ${BTN_REMOVER_PRODUTO}

Verificar carrinho vazio
    Wait Until Element Is Visible    ${MSG_CARRINHO_VAZIO}    20s
    Element Should Be Visible        ${MSG_CARRINHO_VAZIO}

Verificar quantidade do produto
    [Arguments]    ${quantidade_esperada}=1
    Wait Until Element Is Visible    ${QUANTIDADE_PRODUTO}    20s
    Element Text Should Be           ${QUANTIDADE_PRODUTO}    ${quantidade_esperada}
