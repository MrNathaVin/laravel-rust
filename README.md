<p align="center"><a href="https://laravel.com" target="_blank"><img src="https://raw.githubusercontent.com/laravel/art/master/logo-lockup/5%20SVG/2%20CMYK/1%20Full%20Color/laravel-logolockup-cmyk-red.svg" width="400" alt="Laravel Logo"></a></p>

## About Laravel

Laravel for Rust is a full-stack web framework built for ambitious applications. We believe building software should be a productive, rewarding experience from day one. Laravel gives you everything you need out of the box by handling the foundational pieces of modern web development, such as:

- [Simple, fast routing engine](https://laravel.com/rust/docs/routing).
- Modern frontends in React or Vue with [Inertia](https://laravel.com/rust/docs/inertia).
- Expressive [request validation](https://laravel.com/rust/docs/validation).
- Multiple back-ends for [session](https://laravel.com/rust/docs/session) and [cache](https://laravel.com/rust/docs/cache) storage.
- Expressive, intuitive [database ORM](https://laravel.com/rust/docs/models).
- Database agnostic [schema migrations](https://laravel.com/rust/docs/migrations).
- [Robust background job processing](https://laravel.com/rust/docs/queues).
- [Concurrent task management](https://laravel.com/rust/docs/tasks).
- [Durable, fault-tolerant workflows](https://laravel.com/rust/docs/workflows).
- [Real-time event broadcasting](https://laravel.com/rust/docs/broadcasting).

Laravel is accessible, powerful, and provides tools required for large, robust applications.

## Learning Laravel

Laravel for Rust has extensive and thorough [documentation](https://laravel.com/rust/docs), making it a breeze to get started with the framework. If you're new to Laravel for Rust, start with the [installation guide](https://laravel.com/rust/docs/installation).

## Laravel for Rust CLI

Run application commands from the `hello-world/` directory. Start with `laravel list` to see which commands this application provides.

| Command | Purpose |
| --- | --- |
| `laravel list` | List the available CLI commands. |
| `laravel route:list` | Inspect the registered HTTP routes. |
| `laravel make:migration create_posts_table` | Generate a Rust migration in `database/migrations/`. Replace `create_posts_table` with a name that describes your schema change. |
| `laravel migrate` | Apply pending migrations to the configured database. For this project, set `DATABASE_URL` to a reachable PostgreSQL database first. |
| `laravel queue:work` | Start a worker that processes jobs from the configured queue. |
| `laravel inspire` | Print a quote using the application's example command in [inspire.rs](hello-world/src/console/inspire.rs). |

### Running commands with Cargo or Docker Compose

With Cargo, pass the command after `--`. For example, from `hello-world/`, list the application's routes with:

```sh
cargo run --locked -- route:list
```

With Docker Compose, run the same command from the repository root once the `app` service is running:

```sh
docker compose exec app cargo run --locked -- route:list
```

With `docker exec -it`, use `docker compose ps -q app` to get the running container's ID. The following works in PowerShell and Bash from the repository root.

```sh
docker exec -it $(docker compose ps -q app) cargo run --locked -- route:list
```

To run several commands in one session, open a shell with `docker exec -it $(docker compose ps -q app) sh`. Inside the container, run commands such as `cargo run --locked -- list`. Type `exit` to leave the shell.

## Code of Conduct

In order to ensure that the Laravel community is welcoming to all, please review and abide by the [Code of Conduct](https://laravel.com/docs/contributions#code-of-conduct).

## Security Vulnerabilities

If you discover a security vulnerability within Laravel, please send an e-mail to Taylor Otwell via [taylor@laravel.com](mailto:taylor@laravel.com). All security vulnerabilities will be promptly addressed.

## License

Laravel for Rust is open-sourced software licensed under the [MIT license](https://opensource.org/licenses/MIT).
