class EquipmentController < ApplicationController
  def index
    render json: Equipment.all, status: :ok
  end

  def show
    item = Equipment.find_by(id: params[:id])
    if item
      render json: item, status: :ok
    else
      render json: { error: "Equipment not found" }, status: :not_found
    end
  end

  def create
    item = Equipment.new(equipment_params)
    if item.save
      render json: item, status: :created
    else
      render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    item = Equipment.find_by(id: params[:id])
    if item
      if item.update(equipment_params)
        render json: item, status: :ok
      else
        render json: { errors: item.errors.full_messages }, status: :unprocessable_entity
      end
    else
      render json: { error: "Equipment not found" }, status: :not_found
    end
  end

  def destroy
    item = Equipment.find_by(id: params[:id])
    if item
      item.destroy
      head :no_content
    else
      render json: { error: "Equipment not found" }, status: :not_found
    end
  end

  private

  def equipment_params
    params.require(:equipment).permit(:name, :serial_number, :status, :category_id)
  end
end