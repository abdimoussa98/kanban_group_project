# Kanban Board

A multi-user kanban board built with Ruby on Rails as a group project for COMP 4081 in spring 2021. It is kept here for reference and is no longer developed.

## Features

- Work is organized as **projects → boards → categories (columns) → tasks → comments**.
- Tasks have an owner, due date, estimated work in minutes and a description, and can move between categories.
- Users can be assigned at the project, board, category or task level.
- Permissions to edit, delete, add users and remove users are granted per item.
- The manager of an item can be changed, and admin accounts bypass the permission checks.
- Sign-up and sign-in use Devise.

## Run it

You need [Docker](https://docs.docker.com/get-docker/), and nothing else.

```sh
git clone https://github.com/abdimoussa98/kanban_group_project.git
cd kanban_group_project
docker compose up -d
```

Then open <http://localhost:3000>. The first run takes several minutes to build. It also creates the database and loads the sample data.

| Sample account | Password | Role |
| --- | --- | --- |
| `bob@email.com` | `password` | Manages the sample project |
| `alice@email.com` | `password` | Regular user |
| `admin@email.com` | `password` | Admin |

### Everyday commands

| Command | What it does |
| --- | --- |
| `docker compose stop` | Stop the app and keep its data |
| `docker compose up -d` | Start it again |
| `docker compose logs -f web` | Follow the Rails log |
| `docker compose up -d --build` | Rebuild after changing the code |
| `docker compose down -v` | Delete the containers **and all data**, for a clean start |

If port 3000 is taken, change the first `3000` under `ports` in `compose.yaml`.

## Tech stack

Ruby 2.7.2, Rails 6.1, PostgreSQL, Webpacker 5 (Node 14), Bootstrap 4 and Devise.

## Where to look

| Path | Contents |
| --- | --- |
| `app/models` | Projects, boards, categories, tasks, comments, and the permission join tables |
| `app/controllers` | Request handling and permission checks |
| `app/views` | ERB pages |
| `config/routes.rb` | All URLs |
| `db/schema.rb`, `db/seeds.rb` | Database structure and sample data |

## Known limitations

- **Run it locally only.** These Ruby, Rails and Node versions no longer get security fixes, and the sample passwords are public. `compose.yaml` only accepts connections from your own computer.
- There are no automated tests; the files in `test/` are generated placeholders.
- The browser console shows `autosize is not defined`, so text boxes do not grow as you type.
- `mimemagic` 0.3.5 was removed from RubyGems, so the Docker build uses 0.3.10. `Gemfile.lock` still lists the original, so installing without Docker will fail until you run `bundle update mimemagic --conservative`.

## Authors

- Marrisa Dobmeier
- Abdurlahman Moussa
- Prentice Britton
- Jeremy Albin
