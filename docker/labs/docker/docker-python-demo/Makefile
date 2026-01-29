# Nome da imagem Docker
IMAGE_NAME = fastapi-demo
MULTISTAGE_DOCKERFILE = Dockerfile-multistage
NO_MULTISTAGE_DOCKERFILE = Dockerfile-no-multistage

# Comandos básicos
.PHONY: build-multistage build-no-multistage run stop logs test clean

# Construir a imagem com Multi-Stage Build
build-multistage:
	@echo "🚀 Construindo imagem otimizada (Multi-Stage)..."
	docker build -t $(IMAGE_NAME) -f $(MULTISTAGE_DOCKERFILE) .

# Construir a imagem SEM Multi-Stage Build
build-no-multistage:
	@echo "⚠️  Construindo imagem sem otimização (No Multi-Stage)..."
	docker build -t $(IMAGE_NAME) -f $(NO_MULTISTAGE_DOCKERFILE) .

# Rodar o container na porta 8000
run:
	docker run -d --name $(IMAGE_NAME) -p 8000:8000 $(IMAGE_NAME)

# Parar e remover o container
stop:
	docker stop $(IMAGE_NAME) && docker rm $(IMAGE_NAME)

# Exibir logs do container em tempo real
logs:
	docker logs -f $(IMAGE_NAME)

# Testar a API (Requer curl instalado)
test:
	@echo "🔍 Testando a API..."
	curl -X POST "http://localhost:8000/users/" -H "Content-Type: application/json" -d '{"name": "Alice", "email": "alice@email.com"}'
	curl -X GET "http://localhost:8000/users/1"

# Remover imagem e container (limpeza total)
clean:
	docker stop $(IMAGE_NAME) || true
	docker rm $(IMAGE_NAME) || true
	docker rmi $(IMAGE_NAME) || true
