*** Settings ***

Resource    ../resource/pages/produtosPage.robot
Resource    ../resource/pages/carrinhoPage.robot

Test Setup       Abrir navegador
Test Teardown    Fechar Navegador

*** Test Cases ***

Adicionar produto ao carrinho com sucesso
    Ir para a página de produtos
    Abrir detalhe do primeiro produto
    Adicionar primeiro produto ao carrinho
    Clicar em ver carrinho
    Verificar produto adicionado ao carrinho

Remover produto do carrinho com sucesso
    Ir para a página de produtos
    Abrir detalhe do primeiro produto
    Adicionar primeiro produto ao carrinho
    Clicar em ver carrinho
    Verificar produto adicionado ao carrinho
    Remover produto do carrinho
    Verificar carrinho vazio

Verificar quantidade do produto no carrinho
    Ir para a página de produtos
    Abrir detalhe do primeiro produto
    Adicionar primeiro produto ao carrinho
    Clicar em ver carrinho
    Verificar quantidade do produto    1