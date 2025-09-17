# fish-docker-helpers

Fisher plugin для [fish shell](https://fishshell.com/), который приносит в Fish удобные сокращения (**abbr**) и функции для работы с **Docker** и **Docker Compose**, а также устанавливает официальные автодополнения.

Плагин вдохновлён плагином `docker-compose` из Oh My Zsh, но расширен и адаптирован под fish.

---

## 🚀 Возможности

### 🔹 Автодополнения

- Устанавливаются официальные completions от Docker:
  ```fish
  docker completion fish > ~/.config/fish/completions/docker.fish
  ```
- Подсказки работают для docker и docker compose.

### 🔹Сокращения (abbr)

#### Docker Compose

| Abbr   | Команда                                 |
| ------ | --------------------------------------- |
| `dco`  | `docker compose`                        |
| `dcb`  | `docker compose build`                  |
| `dcbn` | `docker compose build --no-cache`       |
| `dce`  | `docker compose exec`                   |
| `dcr`  | `docker compose run --rm`               |
| `dcd`  | `docker compose down`                   |
| `dcdv` | `docker compose down -v`                |
| `dcl`  | `docker compose logs`                   |
| `dclf` | `docker compose logs -f --tail=100`     |
| `dcp`  | `docker compose ps`                     |
| `dcre` | `docker compose restart`                |
| `dcrm` | `docker compose rm`                     |
| `dcs`  | `docker compose start`                  |
| `dct`  | `docker compose top`                    |
| `dcu`  | `docker compose up`                     |
| `dcub` | `docker compose up --build`             |
| `dcud` | `docker compose up -d`                  |
| `dcuf` | `docker compose up -d --force-recreate` |
| `dck`  | `docker compose kill`                   |
| `dcof` | `docker compose stop`                   |

#### Docker

| Abbr        | Команда                                                             |
| ----------- | ------------------------------------------------------------------- |
| `d`         | `docker`                                                            |
| `dps`       | `docker ps`                                                         |
| `dpsa`      | `docker ps -a`                                                      |
| `di`        | `docker images`                                                     |
| `dip`       | `docker image prune -a`                                             |
| `dnet`      | `docker network`                                                    |
| `dnetls`    | `docker network ls`                                                 |
| `dvol`      | `docker volume`                                                     |
| `dvolls`    | `docker volume ls`                                                  |
| `dvolprune` | `docker volume prune`                                               |
| `db`        | `docker build`                                                      |
| `dbt`       | `docker build -t`                                                   |
| `drun`      | `docker run --rm -it`                                               |
| `dstart`    | `docker start`                                                      |
| `dstop`     | `docker stop`                                                       |
| `drestart`  | `docker restart`                                                    |
| `dlogs`     | `docker logs`                                                       |
| `dlogsf`    | `docker logs -f --tail=100`                                         |
| `dexit`     | `docker exec -it`                                                   |
| `dcpfile`   | `docker cp` (⚠️ чтобы не конфликтовать с `dcp = docker compose ps`) |
| `drm`       | `docker rm`                                                         |
| `drm!`      | `docker rm -f`                                                      |
| `dri`       | `docker rmi`                                                        |
| `dri!`      | `docker rmi -f`                                                     |
| `dprune`    | `docker system prune`                                               |
| `dpruneall` | `docker system prune -a`                                            |

### 🔹Функции

- `dcrs <service>` — перезапустить один сервис в docker-compose (`stop + rm + up -d`).
- `dstopall` — остановить все запущенные контейнеры.
- `drmstopped` — удалить все остановленные контейнеры.
- `dpruneall` — агрессивно почистить всё (контейнеры, образы, сети, кеш сборки) с подтверждением.
- `dlogs [container]` — `docker logs -f --tail=200`; если аргумент не указан, откроется интерактивный выбор контейнера через `fzf`.
- `dcshell <service> [cmd]` — войти внутрь сервиса (`bash`, fallback на `sh`).

### 🔧 Установка

#### Через Fisher (локально)

```fish
fisher install ~/Developer/fish-docker-helpers
```

#### Через GitHub

(после пуша в репозиторий)

```fish
fisher install dekonix/fish-docker-helpers
```

### 🔄 Обновление completions

Выполнить один раз (или по необходимости):

```fish
docker-helpers-update-completions
```

Это создаст (или перезапишет) файл `~/.config/fish/completions/docker.fish` с официальными автодополнениями Docker.

### 📝 Требования

- fish shell ≥ 3.x
- Fisher
- Docker CLI (20.10+), Docker Compose v2 (как docker compose)
