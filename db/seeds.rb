# Clear existing data to prevent duplicate errors if run multiple times
MaintenanceRecord.destroy_all
Equipment.destroy_all
Category.destroy_all

# 1. Create Categories
electronics = Category.create!(name: "Electronics")
biomedical = Category.create!(name: "Biomedical")
chemical = Category.create!(name: "Chemical")

# 2. Create Equipment matching the required serial number format (XXX-NNN)
eq1 = Equipment.create!(
  name: "Centrifuge HighSpeed",
  serial_number: "BIO-001",
  status: "available",
  category: biomedical
)

eq2 = Equipment.create!(
  name: "Mass Spectrometer",
  serial_number: "CHM-002",
  status: "in_use",
  category: chemical
)

eq3 = Equipment.create!(
  name: "Oscilloscope 4-Channel",
  serial_number: "ELC-003",
  status: "maintenance",
  category: electronics
)

# 3. Create Maintenance Records with non-future dates
MaintenanceRecord.create!(
  description: "Routine rotor calibration and safety latch check.",
  performed_at: 2.days.ago,
  equipment: eq1
)

MaintenanceRecord.create!(
  description: "Replaced vacuum pump oil and cleaned ion source.",
  performed_at: 1.week.ago,
  equipment: eq2
)

puts "Successfully seeded #{Category.count} categories, #{Equipment.count} equipment pieces, and #{MaintenanceRecord.count} maintenance records!"