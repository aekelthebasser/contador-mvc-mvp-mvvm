require_relative '../model'
require 'observer'

module MVVM
  class ViewModel
    include Observable
    attr_reader :valor

    def initialize
      @model = ContadorModel.new
      @valor = 0
      atualizar
    end

    def incrementar
      @model.incrementar
      atualizar
    end

    def resetar
      @model.resetar
      atualizar
    end

    private

    def atualizar
      @valor = @model.valor
      changed
      notify_observers(@valor)
    end
  end
end