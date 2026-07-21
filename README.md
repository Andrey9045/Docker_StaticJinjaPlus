# StaticJinjaPlus Docker Port

Этот репозиторий содержит Dockerfile для сборки образов [StaticJinjaPlus](https://github.com/MrDave/StaticJinjaPlus).

## 📦 Доступные образы

- `static-jinja-plus:0.1.0` — на базе Ubuntu
- `static-jinja-plus:0.1.0-slim` — на базе python-slim
- `static-jinja-plus:0.1.1` — на базе Ubuntu
- `static-jinja-plus:0.1.1-slim` — на базе python-slim
- `static-jinja-plus:latest` — последняя стабильная (Ubuntu)
- `static-jinja-plus:latest-slim` — последняя стабильная (slim)
- `static-jinja-plus:develop` — свежая разработка (Ubuntu)
- `static-jinja-plus:develop-slim` — свежая разработка (slim)

## 🛠️ Сборка образов

### Стабильная версия на Ubuntu
```bash
docker build --build-arg VERSION=0.1.0 --build-arg CHECKSUM=3555bcfd670e134e8360ad934cb5bad1bbe2a7dad24ba7cafa0a3bb8b23c6444 -t static-jinja-plus:0.1.0 -f Dockerfile .
```

### Стабильная версия на slim
```bash
docker build --build-arg VERSION=0.1.0 --build-arg CHECKSUM=3555bcfd670e134e8360ad934cb5bad1bbe2a7dad24ba7cafa0a3bb8b23c6444 -t static-jinja-plus:0.1.0-slim -f Dockerfile.slim .
```

### Версия 0.1.1 на Ubuntu
```bash
docker build --build-arg VERSION=0.1.1 --build-arg CHECKSUM=30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b -t static-jinja-plus:0.1.1 -f Dockerfile .
```

### Версия 0.1.1 на slim
```bash
docker build --build-arg VERSION=0.1.1 --build-arg CHECKSUM=30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b -t static-jinja-plus:0.1.1-slim -f Dockerfile.slim .
```

### Версия latest(0.1.1) на Ubuntu
```bash
docker build --build-arg VERSION=0.1.1 --build-arg CHECKSUM=30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b -t static-jinja-plus:latest -f Dockerfile .
```

### Версия latest(0.1.1) на slim
```bash
docker build --build-arg VERSION=0.1.1 --build-arg CHECKSUM=30d9424df1eddb73912b0e2ad5375fa2c876c8e30906bec91952dfb75dcf220b -t static-jinja-plus:latest-slim -f Dockerfile.slim .
```

### Разработка (develop) на Ubuntu
```bash
docker build -t static-jinja-plus:develop -f Dockerfile.dev .
```

### Разработка (develop) на slim
```bash
docker build -t static-jinja-plus:develop-slim -f Dockerfile.dev.slim .
```

### Загрузка на Docker Hub
```bash
docker tag static-jinja-plus:0.1.0 dikinsa/static-jinja-plus:0.1.0
docker push dikinsa/static-jinja-plus:0.1.0
```