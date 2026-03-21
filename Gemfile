source "https://rubygems.org"

gem "rails", "~> 8.1.2"
gem "propshaft"
gem "pg", "~> 1.5"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "jbuilder"

gem "tzinfo-data", platforms: %i[ windows jruby ]

gem "solid_cache"
gem "solid_queue"
gem "solid_cable"

gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false
gem "image_processing", "~> 1.2"

# --- projeto: embedding backends ---
gem "informers"        # local — all-MiniLM-L6-v2, zero API
gem "ruby-openai"      # ollama — aponta para localhost:11434
gem "groq"

# --- projeto: busca vetorial ---
gem "neighbor"         # cosine similarity via pgvector + ActiveRecord
gem "pgvector"         # suporte a tipo vector nas migrations

# --- projeto: utilitários ---
gem "rack-cors"        # permite chamadas de agentes externos
gem "dotenv-rails"     # carrega .env.*

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "bundler-audit", require: false
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false

  # --- projeto: testes ---
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "faker"
end

group :development do
  gem "web-console"
end

group :test do
  gem "shoulda-matchers"
  gem "webmock"        # mockar chamadas ao Ollama
end