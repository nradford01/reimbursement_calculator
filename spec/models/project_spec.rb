require 'rails_helper'
RSpec.describe Project, type: :model do
  describe "city should be an enum" do
    it "returns true" do
      project = Project.new(city_cost: "high_col")
      expect(project.city_cost).to eq("high_col")
    end
  end

  describe "cost calculation" do
    it "calculates cost for 1 day" do
      project = Project.new(start_date: Date.today, end_date: Date.today, city_cost: "low_col")
      expect(project.calculate_cost).to eq(Project::TRAVEL_LCOL)
    end

    it "calculates cost for 2 days" do
      project = Project.new(start_date: Date.today, end_date: Date.today + 1, city_cost: "high_col")
      expect(project.calculate_cost).to eq(Project::TRAVEL_HCOL * 2)
    end

    it "calculates cost for more than 2 days" do
      project = Project.new(start_date: Date.today, end_date: Date.today + 4, city_cost: "low_col")
      expect(project.calculate_cost).to eq((Project::TRAVEL_LCOL * 2) + (Project::LOW_COL * 3))
    end
  end

  describe "combine_projects" do
    it "merges overlapping date ranges" do
      project1 = Project.create(start_date: Date.new(2023, 1, 1), end_date: Date.new(2023, 1, 10))
      project2 = Project.create(start_date: Date.new(2023, 1, 5), end_date: Date.new(2023, 1, 15))
      project3 = Project.create(start_date: Date.new(2023, 1, 20), end_date: Date.new(2023, 1, 25))

      combined_projects = Project.combine_projects([project1, project2, project3])
      expect(combined_projects.size).to eq(2)
      expect(combined_projects.first.start_date).to eq(Date.new(2023, 1, 1))
      expect(combined_projects.first.end_date).to eq(Date.new(2023, 1, 15))
      expect(combined_projects.last.start_date).to eq(Date.new(2023, 1, 20))
      expect(combined_projects.last.end_date).to eq(Date.new(2023, 1, 25))
    end
  end
end

