module Api
  module V1
    class Api::V1::TodosController < ApplicationController
      def index
        render json: Todo.all
      end

      def show
        render json:Todo.find(params[:id])
      end

      def create
        todo=Todo.new(todo_params)
        if todo.save
          render json:todo,status: :created
        else
          render json:todo.errors,status: :unprocessable_entity
        end
      end

      def update
        todo=Todo.find(params[:id])
        if todo.update(todo_params)
          render json:todo
        else
          render json:todo.errors,status: :unprocessable_entity
        end
      end

      def destroy
        Todo.find(params[:id]).destroy
        head :no_content
      end

      private
      def todo_params
        params.require(:todo).permit(:title,:completed)
      end

    end
  end
end
