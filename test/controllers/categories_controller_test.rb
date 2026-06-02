require "test_helper"

class LabEquipmentApiTest < ActionDispatch::IntegrationTest
  setup do
    @category = Category.create!(name: "Biomedical Lab")
    @equipment = Equipment.create!(
      name: "Centrifuge HighSpeed",
      serial_number: "ELC-001",
      status: "available",
      category_id: @category.id
    )
  end

  # --- VALIDATIONS ---
  test "should enforce category name length constraint" do
    invalid_cat = Category.new(name: "Ab")
    assert_not invalid_cat.valid?
  end

  test "should enforce unique and formatted serial number" do
    invalid_eq = Equipment.new(
      name: "Microscope",
      serial_number: "invalid-serial",
      status: "available",
      category_id: @category.id
    )
    assert_not invalid_eq.valid?
  end

  test "should enforce non-future maintenance dates" do
    invalid_record = MaintenanceRecord.new(
      description: "Future check",
      performed_at: 1.day.from_now,
      equipment_id: @equipment.id
    )
    assert_not invalid_record.valid?
  end

  # --- ENDPOINTS ---
  test "should get categories index" do
    get "/categories"
    assert_response :success
  end

  test "should create category" do
    assert_difference("Category.count", 1) do
      post "/categories", params: { category: { name: "Chemistry Lab" } }
    end
    assert_response :created
  end

  test "should get equipment index" do
    get "/equipment"
    assert_response :success
  end

  test "should create equipment" do
    assert_difference("Equipment.count", 1) do
      post "/equipment", params: { 
        equipment: { 
          name: "Mass Spec", 
          serial_number: "XYZ-999", 
          status: "available", 
          category_id: @category.id 
        } 
      }
    end
    assert_response :created
  end

  test "should update equipment status" do
    patch "/equipment/#{@equipment.id}", params: { equipment: { status: "in_use" } }
    assert_response :success
    @equipment.reload
    assert_equal "in_use", @equipment.status
  end

  test "should get maintenance records index for equipment" do
    get "/equipment/#{@equipment.id}/maintenance_records"
    assert_response :success
  end
end