*** Settings ***

Resource    commonPage.robot

*** Variables ***

${PRIMEIRO_PRODUTO}          xpath=(//a[@href='/product_details/1'])[1]
${BTN_ADICIONAR_CARRINHO}    xpath=//button[contains(.,'Add to cart')]
${BTN_VER_CARRINHO}          xpath=//u[text()='View Cart']

*** Keywords ***

Ir para a página de produtos
    Clicar para abrir 'Products'
    Fechar anúncio se existir
    Wait Until Element Is Visible    ${PRIMEIRO_PRODUTO}    20s

Abrir detalhe do primeiro produto
    Go To    ${URL}product_details/1
    Fechar anúncio se existir

Adicionar primeiro produto ao carrinho
    Abrir detalhe do primeiro produto
    Fechar anúncio se existir
    Wait Until Element Is Visible    ${BTN_ADICIONAR_CARRINHO}    20s
    Click Element                    ${BTN_ADICIONAR_CARRINHO}

Clicar em ver carrinho
    Fechar anúncio se existir
    Wait Until Element Is Visible    ${BTN_VER_CARRINHO}    20s
    Click Element                    ${BTN_VER_CARRINHO}
