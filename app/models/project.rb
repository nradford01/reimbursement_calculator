class Project < ApplicationRecord
  enum :city_cost, { low_col: 0, high_col: 1 }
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
end
