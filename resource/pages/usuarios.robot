*** Settings ***

Library    FakerLibrary    locale=pt_PT

*** Keywords ***

Gerar dados de utilizador
    ${nome}         FakerLibrary.First Name
    ${apelido}      FakerLibrary.Last Name
    ${email}        FakerLibrary.Email
    ${morada}       FakerLibrary.Street Address
    ${cidade}       FakerLibrary.City
    ${estado}       FakerLibrary.State
    ${zip}          FakerLibrary.Postcode
    ${telemovel}    FakerLibrary.Phone Number
    RETURN    ${nome}    ${apelido}    ${email}    ${morada}    ${cidade}    ${estado}    ${zip}    ${telemovel}

Gerar email único
    ${email}    FakerLibrary.Email
    RETURN      ${email}
