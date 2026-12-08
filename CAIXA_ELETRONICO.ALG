algoritmo "Caixa_Eletronico"

var
   contaExiste, senhaCorreta: caractere
   saquePermitido, outraOperacao: caractere
   saldo, valorSaque: real
   operacao: caractere

inicio
   outraOperacao <- "S"

   repita
      escreval("===== CAIXA ELETRONICO =====")
      escreval("Insira o cartao.")
      escreval("1 - Saque")
      escreval("2 - Deposito")
      escreval("3 - Extrato de saldo")
      escreva("Escolha a operacao: ")
      leia(operacao)

      escreva("A conta esta cadastrada? (S/N): ")
      leia(contaExiste)

      se contaExiste = "S" entao
         escreva("A senha esta correta? (S/N): ")
         leia(senhaCorreta)

         se senhaCorreta = "S" entao
            escreva("A conta permite saque? (S/N): ")
            leia(saquePermitido)

            se operacao = "1" entao
               se saquePermitido = "S" entao
                  escreva("Digite o saldo disponivel: R$ ")
                  leia(saldo)

                  escreva("Digite o valor do saque: R$ ")
                  leia(valorSaque)

                  se valorSaque > 0 entao
                     se saldo >= valorSaque entao
                        saldo <- saldo - valorSaque

                        escreval("Saque autorizado!")
                        escreval("Retire seu dinheiro.")
                        escreval("Saldo atualizado: R$ ", saldo:0:2)

                        escreva("Deseja comprovante? (S/N): ")
                        leia(outraOperacao)

                        se outraOperacao = "S" entao
                           escreval("Imprimindo comprovante...")
                        fimse
                     senao
                        escreval("Saldo insuficiente!")
                     fimse
                  senao
                     escreval("Valor de saque invalido!")
                  fimse
               senao
                  escreval("Saque nao permitido para esta conta.")
               fimse

            senao
               se operacao = "2" entao
                  escreval("Operacao de deposito selecionada.")
                  escreval("Deposito nao implementado neste exemplo.")
               senao
                  se operacao = "3" entao
                     escreval("Consulta de saldo selecionada.")
                     escreval("Saldo deve ser consultado no sistema.")
                  senao
                     escreval("Operacao invalida!")
                  fimse
               fimse
            fimse

         senao
            escreval("Senha incorreta!")
         fimse

      senao
         escreval("Conta nao encontrada!")
      fimse

      escreval("Retire seu cartao.")
      escreva("Deseja realizar outra operacao? (S/N): ")
      leia(outraOperacao)

   ate outraOperacao = "N"

   escreval("Obrigado por utilizar o caixa eletronico!")
   escreval("FIM DO PROGRAMA.")

fimalgoritmo