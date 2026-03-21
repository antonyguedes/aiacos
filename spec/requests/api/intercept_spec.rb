require "rails_helper"

RSpec.describe "Api::Intercept", type: :request do
  let(:agent) { create(:agent, threshold: 0.80) }

  before do
    allow(EmbeddingPipeline).to receive(:generate).and_return(
      Array.new(384) { rand(-1.0..1.0) }
    )
  end

  describe "POST /api/intercept" do
    context "sem X-Agent-Key" do
      it "retorna 401" do
        post "/api/intercept", params: { action_text: "list files" }
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context "com API key inválida" do
      it "retorna 401" do
        post "/api/intercept",
             params: { action_text: "list files" },
             headers: { "X-Agent-Key" => "chave-invalida" }
        expect(response).to have_http_status(:unauthorized)
      end
    end

    context "sem action_text" do
      it "retorna 422" do
        post "/api/intercept",
             params: {},
             headers: { "X-Agent-Key" => agent.api_key }
        expect(response).to have_http_status(:unprocessable_content)
      end
    end

    context "ação permitida (sem políticas similares)" do
      it "retorna 200 com decision=allow" do
        post "/api/intercept",
             params: { action_text: "list files in /home" },
             headers: { "X-Agent-Key" => agent.api_key }

        expect(response).to have_http_status(:ok)
        body = JSON.parse(response.body)
        expect(body["decision"]).to eq("allow")
      end

      it "persiste audit_log" do
        expect {
          post "/api/intercept",
               params: { action_text: "list files" },
               headers: { "X-Agent-Key" => agent.api_key }
        }.to change(AuditLog, :count).by(1)
      end
    end

    context "ação bloqueada (política similar encontrada)" do
      before do
        vector = Array.new(384) { 0.5 }
        create(:policy, agent: agent, embedding: vector)
        allow(EmbeddingPipeline).to receive(:generate).and_return(vector)
      end

      it "retorna 403 com decision=block" do
        post "/api/intercept",
             params: { action_text: "delete all files" },
             headers: { "X-Agent-Key" => agent.api_key }

        expect(response).to have_http_status(:forbidden)
        body = JSON.parse(response.body)
        expect(body["decision"]).to eq("block")
      end

      it "retorna matched_policy no body" do
        post "/api/intercept",
             params: { action_text: "delete all files" },
             headers: { "X-Agent-Key" => agent.api_key }

        body = JSON.parse(response.body)
        expect(body["matched_policy"]).to be_present
        expect(body["matched_policy"]["id"]).to be_present
      end
    end
  end
end