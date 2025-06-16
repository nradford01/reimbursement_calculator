require 'rails_helper'
RSpec.describe Project, type: :model do
  describe "city should be an enum" do
    it "returns true" do
      project = Project.new(city_cost: "high_col")
      expect(project.city_cost).to eq("high_col")
    end
  end

  describe "overlapping dates should merge" do
    it "merges overlapping date ranges" do
      project1 = Project.create(start_date: Date.new(2023, 1, 1), end_date: Date.new(2023, 1, 10))
      project2 = Project.create(start_date: Date.new(2023, 1, 5), end_date: Date.new(2023, 1, 15))

      project1.merge_dates([project2])

      expect(project1.start_date).to eq(Date.new(2023, 1, 1))
      expect(project1.end_date).to eq(Date.new(2023, 1, 15))
    end
  end
end

