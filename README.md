---
title: 智旅云图 - AI 旅行规划系统
emoji: 🗺️
colorFrom: indigo
colorTo: blue
sdk: docker
app_port: 7860
---

# 🗺️ 智旅云图

> 融合大模型、RAG、本地攻略与高德地图能力的智能旅行规划系统

输入目的地、日期、预算、人数和偏好 → AI 自动生成结构化旅行方案，包含地图点位、天气、预算拆分、景点图片与可导出文档。

## 功能特性

- **智能行程生成**：基于 LLM + RAG 的多目的地旅行规划
- **知识库检索**：6 个热门目的地本地攻略（北京、大理、成都、西安、厦门、三亚）
- **动态城市支持**：未覆盖城市通过高德 POI 候选生成方案
- **地图可视化**：高德地图集成，路线标注与景点气泡
- **行程管理**：保存、编辑、导出（Markdown/PDF）

## 环境变量

在 HF Space Settings → Secrets 中配置：

| 变量 | 说明 | 必需 |
|------|------|------|
| `LLM_API_KEY` | LLM API 密钥 | ✅ |
| `LLM_MODEL` | 模型名称（默认 deepseek-chat） | - |
| `LLM_BASE_URL` | API 地址（默认 DeepSeek） | - |
| `EMBEDDING_MODEL` | Embedding 模型 | ✅ |
| `AMAP_API_KEY` | 高德地图 API Key | 推荐 |
| `ENABLE_AMAP_ENRICHMENT` | 启用高德 POI 增强 | - |

## 技术栈

- **后端**：FastAPI + LangChain + ChromaDB + SQLite
- **前端**：Vue 3 + Vite + Ant Design Vue + 高德地图 JS API
- **LLM**：兼容 OpenAI API 格式（DeepSeek / Qwen / GPT）
