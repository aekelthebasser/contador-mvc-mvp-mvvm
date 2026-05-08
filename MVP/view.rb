module MVP
  class View
    def initialize(presenter)
      @presenter = presenter
    end

    def iniciar
      loop do
        mostrar(@presenter.valor)
        opcao = obter_opcao

        case opcao
        when 1 then @presenter.incrementar
        when 2 then @presenter.resetar
        when 3 then break
        end
      end
    end

    def mostrar(valor)
      system("clear") || system("cls")
      puts "=" * 30
      puts "   CONTADOR - MVP"
      puts "=" * 30
      puts ""
      puts "   VALOR ATUAL: #{valor}"
      puts ""
      puts "   [1] Incrementar"
      puts "   [2] Resetar"
      puts "   [3] Sair"
      puts ""
      print "   Opção: "
    end

    def obter_opcao
      gets.chomp.to_i
    end

    def mostrar_mensagem(msg)
      puts "   → #{msg}"
      sleep(0.8)
    end
  end
end