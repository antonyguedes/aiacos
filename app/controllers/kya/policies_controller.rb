module Kya
  class PoliciesController < Kya::BaseController
    before_action :set_agent
    before_action :set_policy, only: [:edit, :update, :destroy]

    def new
      @policy = @agent.policies.build
    end

    def create
      @policy = @agent.policies.build(policy_params)

      if @policy.description.present?
        @policy.embedding = EmbeddingPipeline.generate(@policy.description)
      end

      if @policy.save
        redirect_to kya_agent_path(@agent), notice: "Política criada e vetorizada"
      else
        render :new, status: :unprocessable_content
      end
    end

    def edit; end

    def update
      @policy.assign_attributes(policy_params)

      if @policy.description_changed?
        @policy.embedding = EmbeddingPipeline.generate(@policy.description)
      end

      if @policy.save
        redirect_to kya_agent_path(@agent), notice: "Política atualizada"
      else
        render :edit, status: :unprocessable_content
      end
    end

    def destroy
      @policy.destroy
      redirect_to kya_agent_path(@agent), notice: "Política removida"
    end

    private

    def set_agent
      @agent = Agent.find(params[:agent_id])
    end

    def set_policy
      @policy = @agent.policies.find(params[:id])
    end

    def policy_params
      params.require(:policy).permit(:description, :active)
    end
  end
end