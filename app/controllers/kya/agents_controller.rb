module Kya
  class AgentsController < Kya::BaseController
    before_action :set_agent, only: [:show, :edit, :update, :destroy]

    def index
      @agents = Agent.order(created_at: :desc)
    end

    def show
      @policies  = @agent.policies.active.order(created_at: :desc)
      @audit_logs = @agent.audit_logs.recent.limit(20)
    end

    def new
      @agent = Agent.new
    end

    def create
      @agent = Agent.new(agent_params)
      if @agent.save
        redirect_to kya_agent_path(@agent), notice: "Agente criado com sucesso"
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit; end

    def update
      if @agent.update(agent_params)
        redirect_to kya_agent_path(@agent), notice: "Agente atualizado"
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @agent.destroy
      redirect_to kya_agents_path, notice: "Agente removido"
    end

    private

    def set_agent
      @agent = Agent.find(params[:id])
    end

    def agent_params
      params.require(:agent).permit(:name, :threshold, :active)
    end
  end
end