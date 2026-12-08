Algoritmo "comando_motor_com_selo"

Var
   comando: caractere
   motorLigado: logico

Inicio
   motorLigado <- falso

   escreval("===== COMANDO ELETRICO =====")
   escreval("L = Ligar motor")
   escreval("D = Desligar motor")
   escreval("S = Encerrar simulacao")

   repita
      escreval("")
      se motorLigado = verdadeiro entao
         escreval("Estado: MOTOR LIGADO")
      senao
         escreval("Estado: MOTOR DESLIGADO")
      fimse

      escreva("Digite um comando: ")
      leia(comando)

      se comando = "L" entao
         motorLigado <- verdadeiro
         escreval("Partida acionada!")
      senao
         se comando = "D" entao
            motorLigado <- falso
            escreval("Motor desligado!")
         senao
            se comando = "S" entao
               escreval("Encerrando simulacao...")
            senao
               escreval("Comando invalido!")
            fimse
         fimse
      fimse

   ate comando = "S"

   escreval("Simulacao finalizada.")

Fimalgoritmo