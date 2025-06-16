class Project < ApplicationRecord
  enum :city_cost, { low_col: 0, high_col: 1 }
  # put all the number values in one easily accessable place so they can be updated easily 
  # and are not are clearly labeled during the equations
  TRAVEL_LCOL = 45
  TRAVEL_HCOL = 55
  HIGH_COL = 85
  LOW_COL = 75

  def self.calculate_total_reimbursement_amount(projects)
    combined_projects = Project.combine_projects(projects)
    combined_projects.sum(&:calculate_project_cost)
  end

  def calculate_project_cost
    days = date_range.count
    if days <= 2
      travel_day_value(days)
    else
      travel_day_value(2) + work_day_value(days - 2)
    end
  end

  def self.combine_projects(projects)
    working_projects = projects.dup # Don't merge the real objects as there are probably plenty of other reasons the software would need them seperated.
    working_projects.sort_by! { |project| [project.start_date, project.end_date] } # Hopefully this will speed up the process of finding overlapping pairs.
    loop do
      overlapping_pair = find_overlapping_pair(working_projects)

      break if overlapping_pair.empty? # Never forget to exit your loop!!!
      
      project1, project2 = overlapping_pair
      
      project1.start_date = [project1.start_date, project2.start_date].min
      project1.end_date = [project1.end_date, project2.end_date].max
      project1.city_cost = "high_col" if project2.city_cost == "high_col" # Making an executive decision to give the worker the HCOL amount. This is in my list of questions I would clarify with the "Client".
      project1.save
      
      working_projects.delete(project2)
    end
    
    working_projects # This is now the combined list of projects
  end

  def overlaps_with?(other_project)
    (self.start_date <= other_project.end_date) && (other_project.start_date <= self.end_date)
  end

  private

  def self.find_overlapping_pair(projects)
    first_pair = projects.combination(2).find do |project1, project2|
      project1.overlaps_with?(project2)
    end
    return first_pair || [] # I know that return is redundant according to modern styling, but I like Return. I think it makes the code more readable.
  end

  def date_range
    start_date..end_date
  end

  def city_cost_value
    case city_cost
    when "low_col"
      LOW_COL
    when "high_col"
      HIGH_COL
    else
      0
    end
  end

  def travel_cost_value
    case city_cost
    when "low_col"
      TRAVEL_LCOL
    when "high_col"
      TRAVEL_HCOL
    else
      0
    end
  end

  def travel_day_value(days)
    travel_cost_value * days
  end

  def work_day_value(days)
    city_cost_value * days
  end

end
