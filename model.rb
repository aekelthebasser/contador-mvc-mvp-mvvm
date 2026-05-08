class ContadorModel
  attr_reader :valor

  def initialize
    @valor = 0
  end

  def incrementar
    @valor += 1
  end

  def resetar
    @valor = 0
  end
end