# == Schema Information
#
# Table name: employees
#
#  id         :bigint           not null, primary key
#  name       :string
#  dob        :date
#  salary     :decimal(10, 2)
#  discount   :decimal(10, 2)
#  created_at :datetime         not null
#  updated_at :datetime         not null
class Employee < ApplicationRecord
  # Associations
  has_many :documents, dependent: :destroy
  has_many :addresses, dependent: :destroy
  has_many :contacts, dependent: :destroy

  scope :max_salary, -> { maximum(:salary) }
  scope :min_salary, -> { minimum(:salary) }

  # Nested attributes for form (requirement 2.3)
  accepts_nested_attributes_for :documents, allow_destroy: true, reject_if: :all_blank
  accepts_nested_attributes_for :addresses, allow_destroy: true, reject_if: :all_blank
  accepts_nested_attributes_for :contacts, allow_destroy: true, reject_if: :all_blank

  # Validations
  validates :name, presence: true
  validates :dob, presence: true
  validates :salary, numericality: { greater_than_or_equal_to: 0 }
  validates :discount, numericality: { greater_than_or_equal_to: 0 }
end
