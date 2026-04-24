# 🧭 Pathfinder — Orientação de Carreira via WhatsApp + IA

> **FIAP Global Solution 2025 · Grupo Datateston · Tecnólogo em Data Science**

Chatbot inteligente acessado via WhatsApp que utiliza IA conversacional para identificar habilidades, recomendar carreiras com futuro, analisar risco de automação e entregar trilhas de upskilling personalizadas, democratizando a orientação profissional para quem mais precisa.

🎥 [Assistir ao pitch (YouTube)](https://www.youtube.com/watch?v=otNqzWyW2ec)

---

## 🗂️ Estrutura do Repositório

```
pathfinder/
├── Pathfinder_GS.ipynb              # Análise exploratória dos dados da plataforma
├── criação_das_tabelas.sql          # Schema PostgreSQL (Supabase)
├── prototipo_integração_whats_e_IA.json  # Workflow n8n (WhatsApp → IA → resposta)
└── data/
    ├── kpis_pathfinder.csv
    ├── top_carreiras_pathfinder.csv
    ├── atendimentos_mensais_pathfinder.csv
    ├── distribuicao_faixa_etaria_pathfinder.csv
    └── usuarios_por_estado_pathfinder.csv
```

---

## 🎯 O Problema

Com 59% dos trabalhadores precisando se requalificar até 2030 (Fórum Econômico Mundial) e 170 milhões de novas funções surgindo enquanto 92 milhões desaparecem, a orientação profissional acessível nunca foi tão urgente.

No Brasil, grupos como jovens em busca do primeiro emprego, trabalhadores 40+ e profissionais em ocupações de alto risco de automação são os mais vulneráveis — e muitas vezes dependem exclusivamente do celular e do WhatsApp para acessar informação. A Pathfinder foi criada para atender exatamente essas pessoas.

---

## 💡 A Solução

A **Pathfinder AI** é um chatbot conversacional via WhatsApp que:

- Identifica habilidades, interesses e objetivos do usuário por meio de conversa natural
- Recomenda carreiras compatíveis com o perfil e com alta demanda futura
- Analisa o risco de automação da profissão atual
- Entrega trilhas de upskilling personalizadas com cursos e recursos
- Acumula dados anonimizados que geram insights B2B para empresas e governos

---

## 🏗️ Arquitetura da Solução

```
WhatsApp ──► EvolutionAPI ──► n8n ──► OpenAI API
                                │         │
                                │    Gera resposta
                                │         │
                           Salva dados    │
                                ▼         ▼
                            Supabase ◄────┘
                           (PostgreSQL)
                                │
               ┌────────────────┤
               ▼                ▼
          Pandas +         Dashboard
         Scikit-Learn       React + TS
        (Insights B2B)    (Visualizações)
```

**Fluxo de uma interação:**
1. Usuário envia mensagem via WhatsApp
2. EvolutionAPI recebe e dispara webhook para o n8n
3. n8n salva a mensagem no Supabase e recupera o histórico da conversa
4. Histórico é enviado ao OpenAI (GPT-4.1-mini) com prompt de mentora de carreira
5. Resposta da IA é entregue ao usuário via EvolutionAPI
6. Dashboard React lê dados do Supabase e exibe insights em tempo real

---

## 🔬 Análise de Dados (`Pathfinder_GS.ipynb`)

O notebook realiza uma análise exploratória completa dos dados simulados da plataforma:

**KPIs gerais:**
| Métrica | Valor |
|---|---|
| Usuários atendidos em 2024 | 45.230 |
| Com médio/alto risco de automação | 68% |
| Carreira mais recomendada | Desenvolvimento de Software |
| Atendimentos em Dez/2024 | 8.234 |

**Visualizações geradas:**
- 📊 Top 10 carreiras mais recomendadas (gráfico de barras horizontais)
- 🥧 Distribuição por faixa etária dos usuários (gráfico de pizza)
- 📈 Evolução mensal de atendimentos em 2024 (gráfico de linha)
- 🗺️ Usuários por estado brasileiro (gráfico de barras)

**Principais insights:**
- Crescimento consistente ao longo de 2024: de 2.400 atendimentos em Janeiro para 8.234 em Dezembro (+243%)
- Público predominante: faixa 25-34 anos (35%), seguido por 18-24 anos (28%)
- SP concentra a maior base de usuários (15.430), seguido por RJ (8.765) e MG (6.543)
- Correlação negativa confirmada entre ranking de carreira e volume de recomendações (método validado)

---

## 🗄️ Banco de Dados (`criação_das_tabelas.sql`)

Schema PostgreSQL hospedado no Supabase com 6 tabelas:

| Tabela | Descrição |
|---|---|
| `conversations` | Histórico completo de mensagens (user/assistant) com índices por telefone e `conversation_id` |
| `top_carreiras` | Carreiras mais recomendadas pela plataforma |
| `distribuicao_faixa_etaria` | Distribuição percentual dos usuários por idade |
| `atendimentos_mensais` | Volume de atendimentos mês a mês |
| `usuarios_por_estado` | Base de usuários segmentada por UF |
| `kpis` | Métricas-chave consolidadas da plataforma |

A tabela `conversations` suporta o histórico persistente de cada usuário (identificado pelo número de WhatsApp), garantindo que a IA mantenha o contexto entre sessões.

---

## 🤖 Integração WhatsApp + IA (`prototipo_integração_whats_e_IA.json`)

Workflow n8n com 7 nós orquestrados:

```
Webhook → Edit Fields → Create Row (Supabase) → Get History (Supabase)
       → Build Messages (JS) → AI Agent (GPT-4.1-mini) → HTTP Request (resposta WhatsApp)
```

O nó de AI Agent utiliza o seguinte prompt de sistema:
> *"Você é a Pathfinder, uma mentora de carreira amigável via WhatsApp. Seja conversacional, use emojis moderadamente, faça perguntas curtas. Identifique habilidades humanas e recomende carreiras do futuro."*

Para importar no n8n: `Settings → Import Workflow → selecionar o arquivo JSON`.

---

## 🛠️ Stack Tecnológica

| Camada | Tecnologia |
|---|---|
| Análise de dados | Python, Pandas, Matplotlib |
| Banco de dados | PostgreSQL (Supabase) |
| Orquestração | n8n |
| Integração WhatsApp | EvolutionAPI |
| IA Conversacional | OpenAI API (GPT-4.1-mini) |
| Frontend (protótipo) | React + TypeScript, Tailwind CSS, Recharts |
| ML (roadmap) | Scikit-Learn (matching usuário × profissão) |

---

## 📦 Como Executar a Análise

```bash
# 1. Clone o repositório
git clone https://github.com/GPFarroco7/pathfinder.git
cd pathfinder

# 2. Instale as dependências
pip install pandas matplotlib jupyter

# 3. Execute o notebook
jupyter notebook Pathfinder_GS.ipynb
```

Os CSVs da pasta `data/` devem estar no mesmo diretório do notebook, ou ajuste os caminhos nas primeiras células.

---

## 🌍 ODS da ONU

O Pathfinder está alinhado com os Objetivos de Desenvolvimento Sustentável:

- **ODS 4** — Educação de Qualidade: democratização do acesso à orientação profissional
- **ODS 8** — Trabalho Decente: suporte à requalificação e empregabilidade
- **ODS 9** — Inovação: uso de IA para inclusão produtiva
- **ODS 10** — Redução das Desigualdades: foco em grupos vulneráveis à automação

---

## 👥 Minha Equipe

| Nome |
|---|---|
| Douglas da Silva Candido |
| Elias Antonio da Silva |
| Guilherme Prado Farroco |
| Guilherme Santos Souza |
| Marcus Vinicius Pionte Kosky |

---

*FIAP · Tecnólogo em Data Science · Global Solution 2025*
