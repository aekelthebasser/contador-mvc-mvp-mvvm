module MVVM
  class View
    def initialize(view_model)
      @view_model = view_model
      @view_model.add_observer(self)
    end

    def update(valor)
      render(valor)
    end

    def iniciar
      loop do
        mostrar_menu
        opcao = gets.chomp.to_i

        case opcao
        when 1
          @view_model.incrementar
          mensagem("Incrementado!")
        when 2
          @view_model.resetar
          mensagem("Resetado!")
        when 3
          mensagem("Até logo!")
          break
        end
      end
    end

    def render(valor)
      system("clear") || system("cls")
      puts "=" * 30
      puts "   CONTADOR - MVVM"
      puts "=" * 30
      puts ""
      puts "   VALOR ATUAL: #{valor}"
      puts ""
    end

    private

    def mostrar_menu
      puts "   [1] Incrementar"
      puts "   [2] Resetar"
      puts "   [3] Sair"
      puts ""
      print "   Opção: "
    end

    def mensagem(msg)
      puts "   → #{msg}"
      sleep(0.8)
      render(@view_model.valor)
    end
  end
end