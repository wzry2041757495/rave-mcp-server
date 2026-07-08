FROM node:20-alpine

RUN npm install -g @brave/brave-search-mcp-server

EXPOSE 8080

ENV BRAVE_MCP_TRANSPORT=http
ENV BRAVE_MCP_PORT=8080
ENV BRAVE_MCP_HOST=0.0.0.0

CMD ["npx", "@brave/brave-search-mcp-server", "--transport", "http"]
