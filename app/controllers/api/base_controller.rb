module Api
  class BaseController < ActionController::API
    before_action :authenticate_agent!

    private

    def authenticate_agent!
      api_key = request.headers["X-Agent-Key"]

      if api_key.blank?
        render json: { error: "X-Agent-Key header ausente" }, status: :unauthorized
        return
      end

      @current_agent = Agent.active.find_by(api_key: api_key)

      unless @current_agent
        render json: { error: "API key inválida ou agente inativo" }, status: :unauthorized
      end
    end

    def current_agent
      @current_agent
    end
  end
end