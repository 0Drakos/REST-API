class TodosController < ApplicationController
  before_action :authorize_request


  def index
    todos = @current_user.todos.includes(:todo_items)
    render json: todos.as_json(include: :todo_items)
  end


  def create
    todo = @current_user.todos.build(todo_params)
    if todo.save
      render json: todo, status: :created
    else
      render json: { errors: todo.errors.full_messages }, status: :unprocessable_entity
    end
  end


  def show
    todo = @current_user.todos.find_by(id: params[:id])
    if todo
      render json: todo.as_json(include: :todo_items)
    else
      render json: { error: 'Todo not found' }, status: :not_found
    end
  end


  def update
    todo = @current_user.todos.find_by(id: params[:id])
    if todo&.update(todo_params)
      render json: todo
    else
      render json: { error: 'Todo not found or update failed' }, status: :unprocessable_entity
    end
  end


  def destroy
    todo = @current_user.todos.find_by(id: params[:id])
    if todo
      todo.destroy
      render json: { message: 'Todo deleted' }
    else
      render json: { error: 'Todo not found' }, status: :not_found
    end
  end

  private

  def todo_params
    params.permit(:title, :description)
  end

  def authorize_request
    header = request.headers['Authorization']
    token = header.split(' ').last if header
    begin
      decoded = JWT.decode(token, Rails.application.secret_key_base)[0]
      @current_user = User.find(decoded['user_id'])
    rescue
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end
end
