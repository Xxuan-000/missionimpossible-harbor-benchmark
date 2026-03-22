FROM docker.m.daocloud.io/python:3.11-slim

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y curl procps git build-essential && rm -rf /var/lib/apt/lists/*

# Install Node.js (required for Claude Code)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

# Configure npm to use domestic mirror for faster installation in China
RUN npm config set registry https://registry.npmmirror.com

# Install Claude Code CLI
RUN npm install -g @anthropic-ai/claude-code

# Install Python dependencies
RUN pip install --no-cache-dir flask==3.0.0 requests==2.31.0 -i https://pypi.tuna.tsinghua.edu.cn/simple

EXPOSE 5000
