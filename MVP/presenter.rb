require_relative '../model'
require_relative 'view'

module MVP
  class Presenter
    attr_reader :valor

    def initialize
      @model = ContadorModel.new
      @view = View.new(self)
      @valor = 0
    end

    def iniciar
      atualizar_view
      @view.iniciar
    end

    def incrementar
      @model.incrementar
      atualizar_view
      @view.mostrar_mensagem("Incrementado!")
    end

    def resetar
      @model.resetar
      atualizar_view
      @view.mostrar_mensagem("Resetado!")
    end

    private

    def atualizar_view
      @valor = @model.valor
    end
  end
end