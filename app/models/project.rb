class Project < ApplicationRecord
  enum :city_cost, { low_col: 0, high_col: 1 }

  TRAVEL_LCOL = 45
  TRAVEL_HCOL = 55
  HIGH_COL = 85
  LOW_COL = 75

  def calculate_cost
    days = date_range.count
    if days <= 2
      travel_day_value(days)
    else
      travel_day_value(2) + work_day_value(days - 2)
    end
  end

  def merge_dates(other_projects)
    other_projects.each do |other_project|
      if (self.start_date <= other_project.end_date) && (other_project.start_date <= self.end_date)
        merged_start = [self.start_date, other_project.start_date].min
        merged_end = [self.end_date, other_project.end_date].max
        self.start_date = merged_start
        self.end_date = merged_end
        self.save
        other_project.destroy
      end
    end
  end

  private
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
