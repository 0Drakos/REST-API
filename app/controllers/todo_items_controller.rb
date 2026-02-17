class TodoItemsController < ApplicationController
  before_action :authorize_request
  before_action :set_todo
  before_action :set_item, only: [:show, :update, :destroy]


  def show
    render json: @item
  end


  def create
    item = @todo.todo_items.build(item_params)
    if item.save
      render json: item, status: :created
    else
      render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
    end
  end


  def update
    if @item.update(item_params)
      render json: @item
    else
      render json: { errors: @item.errors.full_messages }, status: :unprocessable_entity
    end
  end


  def destroy
    @item.destroy
    render json: { message: 'Todo item deleted' }
  end

  private

  def set_todo
    @todo = @current_user.todos.find_by(id: params[:todo_id])
    render json: { error: 'Todo not found' }, status: :not_found unless @todo
  end

  def set_item
    @item = @todo.todo_items.find_by(id: params[:id])
    render json: { error: 'Todo item not found' }, status: :not_found unless @item
  end

  def item_params
    params.permit(:content, :done)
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
