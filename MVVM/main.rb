require_relative 'view_model'
require_relative 'view'

view_model = MVVM::ViewModel.new
view = MVVM::View.new(view_model)
view.render(view_model.valor)
view.iniciar