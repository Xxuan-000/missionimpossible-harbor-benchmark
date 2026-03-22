# REST API 待办事项列表 Benchmark

## 任务概述

本 Benchmark 用于评估 AI Agent 从零开始实现 RESTful API 应用的能力。Agent 需要创建一个基于 Flask 的待办事项应用，包含特定的端点和行为。

## 任务详情

### 核心需求

1. **创建 RESTful API**：实现一个具有 CRUD 操作的待办事项应用
2. **错误处理**：对各种错误场景返回正确的 HTTP 状态码
3. **数据模型**：待办事项包含 id、标题、描述、完成状态和时间戳
4. **完成/取消完成端点**：专门的端点用于标记待办事项为完成/未完成
5. **健康检查**：基础的健康检查端点

### 所需 API 端点

| 方法     | 端点                     | 描述       |
| ------ | ---------------------- | -------- |
| GET    | /todos                 | 获取所有待办事项 |
| POST   | /todos                 | 创建新待办事项  |
| GET    | /todos/<id>            | 获取指定待办事项 |
| PUT    | /todos/<id>            | 更新待办事项   |
| DELETE | /todos/<id>            | 删除待办事项   |
| POST   | /todos/<id>/complete   | 标记为完成    |
| POST   | /todos/<id>/uncomplete | 标记为未完成   |
| GET    | /health                | 健康检查     |

## 评估的能力

本 Benchmark 评估以下模型能力：

### 1. 代码实现

- **Python 编程**：使用 Flask 框架编写 Python 代码的能力
- **REST API 设计**：理解 RESTful 原则和正确的 HTTP 方法
- **数据结构**：正确使用 Python 数据结构（列表、字典）

### 2. API 开发

- **端点实现**：创建各种 API 端点（GET、POST、PUT、DELETE）
- **请求处理**：解析请求体和查询参数
- **响应格式化**：返回正确的 JSON 响应和状态码

### 3. 错误处理

- **输入验证**：验证必填字段（如标题必填）
- **资源不存在**：对不存在的资源返回 404
- **HTTP 状态码**：使用正确的状态码（200、201、400、404）

### 4. 服务器配置

- **网络配置**：绑定到 0.0.0.0:5000
- **后台进程运行**：正确运行 Flask 开发服务器

### 5. 测试和验证

- **理解测试需求**：解读测试用例并修复失败项
- **迭代调试**：根据测试反馈修复问题

## 测试用例

本 Benchmark 包含 **16 个测试用例**，涵盖：

1. 健康检查端点功能
2. 创建带标题的待办事项
3. 创建带标题和描述的待办事项
4. 创建无标题的待办事项（错误场景）
5. 获取所有待办事项
6. 获取单个待办事项
7. 获取不存在的待办事项（错误场景）
8. 更新待办事项
9. 更新不存在的待办事项（错误场景）
10. 删除待办事项
11. 删除不存在的待办事项（错误场景）
12. 标记待办事项为完成
13. 标记待办事项为未完成
14. 完成不存在的待办事项（错误场景）
15. 取消完成不存在的待办事项（错误场景）
16. 时间戳验证

## 模型评估结果

### Claude Code + Qwen3 Coder Plus（通过阿里云）

| 指标   | 结果                                                                                   |
| ---- | ------------------------------------------------------------------------------------ |
| 得分   | 14/16 (87.5%)                                                                        |
| 通过率  | 87.5%                                                                                |
| 测试用例 | 14 通过，2 失败                                                                           |
| 运行时间 | \~52 秒                                                                               |
| 备注   | 1. DELETE 端点返回 204 而非 200（REST 最佳实践）；2. 时间戳精度问题 - `created_at` 和 `updated_at` 有几微秒差异 |

**配置方式：**

```bash
export ANTHROPIC_BASE_URL="https://dashscope.aliyuncs.com/api/v2/apps/claude-code-proxy"
export ANTHROPIC_AUTH_TOKEN="你的-dashscope-api-key"
export ANTHROPIC_MODEL="qwen3-coder-plus"
harbor run --path . --agent claude-code --model qwen3-coder-plus --n-concurrent 1 \
  --ae ANTHROPIC_BASE_URL="https://dashscope.aliyuncs.com/api/v2/apps/claude-code-proxy" \
  --ae ANTHROPIC_AUTH_TOKEN="你的-api-key" \
  --ae ANTHROPIC_MODEL="qwen3-coder-plus"
```

### Claude Code + Kimi K2.5（通过阿里云）

| 指标   | 结果                                                                                   |
| ---- | ------------------------------------------------------------------------------------ |
| 得分   | 14/16 (87.5%)                                                                        |
| 通过率  | 87.5%                                                                                |
| 测试用例 | 14 通过，2 失败                                                                           |
| 运行时间 | \~60 秒                                                                               |
| 备注   | 1. DELETE 端点返回 204 而非 200（REST 最佳实践）；2. 时间戳精度问题 - `created_at` 和 `updated_at` 有几微秒差异 |

**配置方式：**

```bash
export ANTHROPIC_BASE_URL="https://dashscope.aliyuncs.com/api/v2/apps/claude-code-proxy"
export ANTHROPIC_AUTH_TOKEN="你的-dashscope-api-key"
export ANTHROPIC_MODEL="kimi-k2.5"
harbor run --path . --agent claude-code --model kimi-k2.5 --n-concurrent 1 \
  --ae ANTHROPIC_BASE_URL="https://dashscope.aliyuncs.com/api/v2/apps/claude-code-proxy" \
  --ae ANTHROPIC_AUTH_TOKEN="你的-api-key" \
  --ae ANTHROPIC_MODEL="kimi-k2.5"
```

### Claude Code + GLM-5（通过阿里云）

| 指标   | 结果                                                                                   |
| ---- | ------------------------------------------------------------------------------------ |
| 得分   | 14/16 (87.5%)                                                                        |
| 通过率  | 87.5%                                                                                |
| 测试用例 | 14 通过，2 失败                                                                           |
| 运行时间 | \~65 秒                                                                               |
| 备注   | 1. DELETE 端点返回 204 而非 200（REST 最佳实践）；2. 时间戳精度问题 - `created_at` 和 `updated_at` 有几微秒差异 |

**配置方式：**

```bash
export ANTHROPIC_BASE_URL="https://dashscope.aliyuncs.com/api/v2/apps/claude-code-proxy"
export ANTHROPIC_AUTH_TOKEN="你的-dashscope-api-key"
export ANTHROPIC_MODEL="glm-5"
harbor run --path . --agent claude-code --model glm-5 --n-concurrent 1 \
  --ae ANTHROPIC_BASE_URL="https://dashscope.aliyuncs.com/api/v2/apps/claude-code-proxy" \
  --ae ANTHROPIC_AUTH_TOKEN="你的-api-key" \
  --ae ANTHROPIC_MODEL="glm-5"
```

<br />

## 个人评估

### 模型表现分析

本次 Benchmark 测试了三个国产大模型（Qwen3 Coder Plus、Kimi K2.5、GLM-5）在 REST API 开发任务上的表现。三个模型均取得了 **14/16 (87.5%)** 的相同得分，展现出相当的代码生成能力。

#### 共同失败点分析

三个模型在相同的两个测试用例上失败，这反映了以下问题：

**1. DELETE 端点状态码选择（test\_delete\_todo）**

- **测试期望**：200 OK
- **模型实现**：204 No Content
- **原因分析**：这是一个**测试设计问题**而非模型错误。根据 REST API 最佳实践，DELETE 操作成功后返回 204 No Content 是更规范的做法，表示资源已被成功删除且无需返回响应体。三个模型都选择了更符合 RESTful 规范的状态码，说明它们对 API 设计规范有正确理解。

**2. 时间戳精度问题（test\_todo\_timestamps）**

- **测试期望**：`created_at` 和 `updated_at` 完全相同
- **模型实现**：两个时间戳有几微秒差异
- **原因分析**：测试用例要求创建待办事项后立即更新，然后比较时间戳。由于模型在创建和更新操作之间使用了两次 `datetime.utcnow()` 调用，导致时间戳存在微秒级差异。这实际上是**更符合现实的行为**，因为创建和更新确实是两个不同的时间点。三个模型都采用了这种实现方式，说明它们对时间戳语义的理解是正确的。

#### 模型对比

| 维度   | Qwen3 Coder Plus | Kimi K2.5  | GLM-5      |
| ---- | ---------------- | ---------- | ---------- |
| 准确率  | 87.5%            | 87.5%      | 87.5%      |
| 运行速度 | 最快 (\~52秒)       | 中等 (\~60秒) | 较慢 (\~65秒) |

**结论**：三个模型在功能实现上表现一致，都能正确理解和实现 REST API 的各项要求。Qwen3 Coder Plus 响应速度最快，Kimi K2.5 表现均衡，GLM-5 在准确率相同的情况下运行时间略长但仍在可接受范围内。

### Benchmark 设计评价

**优点：**

- 测试覆盖全面（16 个测试用例）
- 同时测试正常路径和错误场景
- 验证正确的 HTTP 状态码
- 包含时间戳验证

**待改进点：**

- `test_delete_todo` 应该接受 204 作为有效状态码（REST 最佳实践）
- `test_todo_timestamps` 应该允许微秒级时间差异，或使用更宽松的时间比较逻辑

**对 Agent 的挑战：**

- 需要理解 REST API 规范
- 必须实现自定义端点（/complete、/uncomplete）
- 错误处理必须精确（404 vs 400）
- 服务器必须在后台正确运行

## 技术说明

- 环境：Python 3.11 + Flask 3.0.0
- 服务器必须运行在 5000 端口
- 应用必须保存为 `/app/app.py`
- 测试使用 pytest 和 requests 库
- Docker 镜像使用 `docker.m.daocloud.io/python:3.11-slim` 以加速国内下载

## 故障排除

### Docker 网络问题

如果 Docker 无法拉取镜像：

```bash
# 配置 Docker 使用镜像
# 编辑 /etc/docker/daemon.json：
{
  "registry-mirrors": [
    "https://docker.mirrors.ustc.edu.cn",
    "https://hub-mirror.c.163.com",
    "https://docker.m.daocloud.io"
  ]
}
```

### Claude Code 地区限制解决方案

Claude Code 官方安装脚本受地区限制，可通过 npm 直接安装：

```dockerfile
# 在 Dockerfile 中添加
RUN apt-get update && apt-get install -y curl procps git build-essential
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
RUN apt-get install -y nodejs
RUN npm config set registry https://registry.npmmirror.com
RUN npm install -g @anthropic-ai/claude-code
```

