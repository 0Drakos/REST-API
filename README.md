# Todo List REST API

A university REST API project for managing a todo list with users, todos, and todo items.

## Features
- User signup, login, logout (JWT authentication)
- CRUD for todos and todo items
- Test-driven development (TDD) with coverage
- OpenAPI (Swagger) documentation

## Technologies Used
- Ruby
- Rails
- SQLite 

## Installation
1. Clone the repository
2. Run `bundle install` to install dependencies
3. Run `rails db:setup` to set up the database

## Running the server
1. Start the Rails server with `rails server` on terminal (if port 3000 is in use, run `rails server -p3001` or another port)
2. The API runs in http://localhost:3000 or the port you chose


## Running tests
- Run `rails test` in terminal


## API Documentation (Swagger)
- See the file `openapi.yaml`
- You can open it in [Swagger Editor](https://editor.swagger.io/)

## Example usage (httpie)
- See the file `httpie_commands.txt` for example requests.
- Replace `<TOKEN>` with the token the terminal gives you when signing up or logging in.

