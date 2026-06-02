class MaintenanceRecordsController < ApplicationController
  def index
    if params[:equipment_id]
      equipment = Equipment.find_by(id: params[:equipment_id])
      if equipment
        render json: equipment.maintenance_records, status: :ok
      else
        render json: { error: "Equipment not found" }, status: :not_found
      end
    else
      render json: MaintenanceRecord.all, status: :ok
    end
  end

  def create
    equipment = Equipment.find_by(id: params[:equipment_id])
    if equipment
      record = equipment.maintenance_records.build(maintenance_params)
      if record.save
        render json: record, status: :created
      else
        render json: { errors: record.errors.full_messages }, status: :unprocessable_entity
      end
    else
      render json: { error: "Equipment not found" }, status: :not_found
    end
  end

  private

  def maintenance_params
    params.require(:maintenance_record).permit(:description, :performed_at)
  end
end