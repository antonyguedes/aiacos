<p align="center">
  <img src="public/logo.png" alt="AIacos Logo" width="400">
</p>

# AIacos - Agent Intent Firewall

AIacos is a specialized firewall designed to monitor and evaluate the **intent** of autonomous AI agents. It acts as a security layer that intercepts agent requests, analyzes their underlying purpose, and ensures they align with predefined safety and compliance policies.

## 🚀 Overview

In an era of autonomous agents, AIacos provides:
- **Real-time Intent Evaluation**: Intercepts and scores agent actions before execution.
- **Dynamic Policy Management**: Customizable rules for different agent personas and environments.
- **Comprehensive Audit Logs**: Detailed traceability of all agent interactions and firewall decisions.
- **Agent Dashboard (KYA)**: A dedicated "Know Your Agent" interface for monitoring and management.

## 🛠 Features

- **Intent Analysis Engine**: Advanced NLP and heuristic models to determine agent intent.
- **Pre-execution Gatekeeping**: Prevents harmful or unauthorized actions before they occur.
- **Seamless Integration**: Simple API-based interception mechanism.
- **Beautiful Management UI**: A modern, responsive dashboard for security operators.

## 📦 Getting Started

### Prerequisites
- Ruby 3.2+
- Rails 7.2+
- PostgreSQL
- Node.js & Yarn/NPM
- **Groq API Key**: Required for intent evaluation.

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/your-repo/AIacos.git
   cd AIacos
   ```

2. Install dependencies:
   ```bash
   bundle install
   npm install
   ```

3. Setup the database:
   ```bash
   rails db:create db:migrate
   ```

### Configuration

1. Copy the example environment file:
   ```bash
   cp .env.example .env
   ```
2. Open `.env` and add your **GROQ_API_KEY**.

4. Start the development server:
   ```bash
   bin/dev
   ```

## 🎨 Brand Palette
- **Deep Background**: `#0A0B10`
- **Brand Purple**: `#6A0DAD`
- **Action Cyan**: `#00F0FF`
- **Soft White**: `#E0E0E0`

## 📄 License
This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
