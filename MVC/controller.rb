require_relative '../model'
require_relative 'view'

module MVC
  class Controller
    def initialize
      @model = ContadorModel.new
      @view = View.new
    end

    def executar
      loop do
        opcao = @view.mostrar(@model.valor)

        case opcao
        when 1
          @model.incrementar
          @view.mostrar_mensagem("Incrementado!")
        when 2
          @model.resetar
          @view.mostrar_mensagem("Resetado!")
        when 3
          @view.mostrar_mensagem("Até logo!")
          break
        end
      end
    end
  end
end