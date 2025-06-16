require 'rails_helper'
RSpec.describe Project, type: :model do
  # describe "city should be an enum" do
  #   it "returns true" do
  #     project = Project.new(city_cost: "high_col")
  #     expect(project.city_cost).to eq("high_col")
  #   end
  # end

  # describe "project cost calculation" do
  #   it "calculates cost for 1 day" do
  #     project = Project.new(start_date: Date.today, end_date: Date.today, city_cost: "low_col")
  #     expect(project.calculate_cost).to eq(Project::TRAVEL_LCOL)
  #   end

  #   it "calculates cost for 2 days" do
  #     project = Project.new(start_date: Date.today, end_date: Date.today + 1, city_cost: "high_col")
  #     expect(project.calculate_cost).to eq(Project::TRAVEL_HCOL * 2)
  #   end

  #   it "calculates cost for more than 2 days" do
  #     project = Project.new(start_date: Date.today, end_date: Date.today + 4, city_cost: "low_col")
  #     expect(project.calculate_cost).to eq((Project::TRAVEL_LCOL * 2) + (Project::LOW_COL * 3))
  #   end
  # end

  # describe "combine_projects" do
  #   it "merges overlapping date ranges" do
  #     project1 = Project.create(start_date: Date.new(2023, 1, 1), end_date: Date.new(2023, 1, 10))
  #     project2 = Project.create(start_date: Date.new(2023, 1, 5), end_date: Date.new(2023, 1, 15))
  #     project3 = Project.create(start_date: Date.new(2023, 1, 20), end_date: Date.new(2023, 1, 25))

  #     combined_projects = Project.combine_projects([project1, project2, project3])
  #     expect(combined_projects.size).to eq(2)
  #     expect(combined_projects.first.start_date).to eq(Date.new(2023, 1, 1))
  #     expect(combined_projects.first.end_date).to eq(Date.new(2023, 1, 15))
  #     expect(combined_projects.last.start_date).to eq(Date.new(2023, 1, 20))
  #     expect(combined_projects.last.end_date).to eq(Date.new(2023, 1, 25))
  #   end
  # end

  describe "Test Case" do
    it "1:" do
      project1 = Project.create(start_date: Date.new(2024, 10, 1), end_date: Date.new(2024, 10, 4), city_cost: "low_col")
      result = Project.calculate_total_reimbursement_amount([project1])
      puts "Test Case 1 Result: #{result}"
      expect(result).to eq(240)
    end
    
    it "2:" do
      project1 = Project.create(start_date: Date.new(2024, 10, 1), end_date: Date.new(2024, 10, 4), city_cost: "low_col")
      project2 = Project.create(start_date: Date.new(2024, 10, 2), end_date: Date.new(2024, 10, 6), city_cost: "high_col")
      project3 = Project.create(start_date: Date.new(2024, 10, 6), end_date: Date.new(2024, 10, 9), city_cost: "low_col")
      result = Project.calculate_total_reimbursement_amount([project1, project2, project3])
      puts "Test Case 2 Result: #{result}"
      expect(result).to eq(705)
    end
    
    it "3:" do
      project1 = Project.create(start_date: Date.new(2024, 9, 30), end_date: Date.new(2024, 10, 3), city_cost: "low_col")
      project2 = Project.create(start_date: Date.new(2024, 10, 5), end_date: Date.new(2024, 10, 7), city_cost: "high_col")
      project3 = Project.create(start_date: Date.new(2024, 10, 8), end_date: Date.new(2024, 10, 8), city_cost: "high_col")
      result = Project.calculate_total_reimbursement_amount([project1, project2, project3])
      puts "Test Case 3 Result: #{result}"
      expect(result).to eq(490)
    end
    
    it "4:" do
      project1 = Project.create(start_date: Date.new(2024, 10, 1), end_date: Date.new(2024, 10, 1), city_cost: "low_col")
      project2 = Project.create(start_date: Date.new(2024, 10, 1), end_date: Date.new(2024, 10, 1), city_cost: "low_col")
      project3 = Project.create(start_date: Date.new(2024, 10, 2), end_date: Date.new(2024, 10, 3), city_cost: "high_col")
      project4 = Project.create(start_date: Date.new(2024, 10, 2), end_date: Date.new(2024, 10, 6), city_cost: "high_col")
      result = Project.calculate_total_reimbursement_amount([project1, project2, project3, project4])
      puts "Test Case 4 Result: #{result}"
      expect(result).to eq(410)
    end
  end
end

