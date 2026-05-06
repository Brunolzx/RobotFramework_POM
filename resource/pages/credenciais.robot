*** Variables ***

# Credenciais de uma conta de demo criada manualmente em automationexercise.com.
# São propositadamente fixas porque servem os testes que dependem de uma
# conta já existente: login, logout e o cenário de "email já registado".

${LOGIN_EMAIL}       Bruno@techlife.pt
${LOGIN_PASSWORD}    Teste1234!

# Para os testes de fluxo de criação de uma nova conta, é utilizado o FakerLibrary.