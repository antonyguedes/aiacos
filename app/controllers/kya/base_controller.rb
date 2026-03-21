module Kya
  class BaseController < ApplicationController
    layout "kya"
    before_action :authenticate!

    private

    def authenticate!
      # por ora, autenticação simples via session
      # na próxima etapa adicionamos Devise ou autenticação nativa do Rails 8
      unless session[:authenticated]
        redirect_to kya_login_path, alert: "Faça login para continuar"
      end
    end
  end
end