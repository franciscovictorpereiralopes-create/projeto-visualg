algoritmo "SistemaDeVendasCompleto"

var
    opcao, quantidade: inteiro
    estoqueCamiseta, estoqueCalca, estoqueTenis: inteiro
    qtdCamiseta, qtdCalca, qtdTenis: inteiro
    preco, subtotal, total, desconto: real
    valorFinal, pagamento, troco: real
    vendas: inteiro

inicio

    // Estoque inicial
    estoqueCamiseta <- 20
    estoqueCalca <- 15
    estoqueTenis <- 10

    // Inicializacao dos valores
    qtdCamiseta <- 0
    qtdCalca <- 0
    qtdTenis <- 0
    total <- 0
    vendas <- 0

    repita

        escreval("")
        escreval("================================")
        escreval("       LOJA DO FUTURO")
        escreval("================================")
        escreval("1 - Camiseta - R$ 40,00")
        escreval("2 - Calca    - R$ 80,00")
        escreval("3 - Tenis    - R$ 150,00")
        escreval("4 - Ver carrinho")
        escreval("5 - Finalizar compra")
        escreval("6 - Consultar estoque")
        escreval("7 - Sair sem comprar")
        escreval("================================")
        escreva("Escolha uma opcao: ")
        leia(opcao)

        escolha opcao

            caso 1
                escreva("Quantidade de camisetas: ")
                leia(quantidade)

                se quantidade > 0 e quantidade <= estoqueCamiseta entao
                    subtotal <- quantidade * 40
                    total <- total + subtotal
                    estoqueCamiseta <- estoqueCamiseta - quantidade
                    qtdCamiseta <- qtdCamiseta + quantidade
                    escreval("Camisetas adicionadas!")
                    escreval("Subtotal: R$ ", subtotal)
                senao
                    escreval("Quantidade invalida ou estoque insuficiente!")
                fimse

            caso 2
                escreva("Quantidade de calcas: ")
                leia(quantidade)

                se quantidade > 0 e quantidade <= estoqueCalca entao
                    subtotal <- quantidade * 80
                    total <- total + subtotal
                    estoqueCalca <- estoqueCalca - quantidade
                    qtdCalca <- qtdCalca + quantidade
                    escreval("Calcas adicionadas!")
                    escreval("Subtotal: R$ ", subtotal)
                senao
                    escreval("Quantidade invalida ou estoque insuficiente!")
                fimse

            caso 3
                escreva("Quantidade de tenis: ")
                leia(quantidade)

                se quantidade > 0 e quantidade <= estoqueTenis entao
                    subtotal <- quantidade * 150
                    total <- total + subtotal
                    estoqueTenis <- estoqueTenis - quantidade
                    qtdTenis <- qtdTenis + quantidade
                    escreval("Tenis adicionados!")
                    escreval("Subtotal: R$ ", subtotal)
                senao
                    escreval("Quantidade invalida ou estoque insuficiente!")
                fimse

            caso 4
                escreval("")
                escreval("======= SEU CARRINHO =======")
                escreval("Camisetas: ", qtdCamiseta)
                escreval("Calcas: ", qtdCalca)
                escreval("Tenis: ", qtdTenis)
                escreval("Total parcial: R$ ", total)

            caso 5
                se total > 0 entao

                    se total >= 500 entao
                        desconto <- total * 0.15
                    senao
                        se total >= 300 entao
                            desconto <- total * 0.10
                        senao
                            desconto <- 0
                        fimse
                    fimse

                    valorFinal <- total - desconto

                    escreval("")
                    escreval("======= FECHAMENTO =======")
                    escreval("Total da compra: R$ ", total)
                    escreval("Desconto: R$ ", desconto)
                    escreval("Valor final: R$ ", valorFinal)

                    escreva("Valor recebido do cliente: R$ ")
                    leia(pagamento)

                    se pagamento >= valorFinal entao
                        troco <- pagamento - valorFinal
                        vendas <- vendas + 1

                        escreval("")
                        escreval("======= NOTA DA VENDA =======")
                        escreval("Camisetas: ", qtdCamiseta)
                        escreval("Calcas: ", qtdCalca)
                        escreval("Tenis: ", qtdTenis)
                        escreval("Total: R$ ", total)
                        escreval("Desconto: R$ ", desconto)
                        escreval("Pago: R$ ", pagamento)
                        escreval("Troco: R$ ", troco)
                        escreval("Compra concluida com sucesso!")

                        total <- 0
                        qtdCamiseta <- 0
                        qtdCalca <- 0
                        qtdTenis <- 0

                    senao
                        escreval("Pagamento insuficiente!")
                        escreval("Faltam R$ ", valorFinal - pagamento)
                        escreval("Tente finalizar novamente.")
                    fimse

                senao
                    escreval("O carrinho esta vazio!")
                fimse

            caso 6
                escreval("")
                escreval("======= ESTOQUE ATUAL =======")
                escreval("Camisetas: ", estoqueCamiseta)
                escreval("Calcas: ", estoqueCalca)
                escreval("Tenis: ", estoqueTenis)

            caso 7
                escreval("Encerrando o sistema...")

            outrocaso
                escreval("Opcao invalida! Escolha de 1 a 7.")

        fimescolha

    ate opcao = 7

    escreval("")
    escreval("======= RELATORIO FINAL =======")
    escreval("Vendas concluidas: ", vendas)
    escreval("Camisetas restantes: ", estoqueCamiseta)
    escreval("Calcas restantes: ", estoqueCalca)
    escreval("Tenis restantes: ", estoqueTenis)
    escreval("Obrigado por utilizar o sistema!")

fimalgoritmo