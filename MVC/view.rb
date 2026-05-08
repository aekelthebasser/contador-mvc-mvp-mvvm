module MVC
  class View
    def mostrar(valor)
      system("clear") || system("cls")
      puts "=" * 30
      puts "   CONTADOR - MVC"
      puts "=" * 30
      puts ""
      puts "   VALOR ATUAL: #{valor}"
      puts ""
      puts "   [1] Incrementar"
      puts "   [2] Resetar"
      puts "   [3] Sair"
      puts ""
      print "   Opção: "
      gets.chomp.to_i
    end

    def mostrar_mensagem(msg)
      puts "   → #{msg}"
      sleep(0.8)
    end
  end
end