module Kya
  class SessionsController < ApplicationController
    def new; end

    def create
      password = ENV.fetch("KYA_PASSWORD", "admin123")
      if params[:password] == password
        session[:authenticated] = true
        redirect_to kya_root_path, notice: "Bem-vindo ao painel KYA"
      else
        flash.now[:alert] = "Senha incorreta"
        render :new, status: :unprocessable_content
      end
    end

    def destroy
      session[:authenticated] = nil
      redirect_to kya_login_path, notice: "Sessão encerrada"
    end
  end
end