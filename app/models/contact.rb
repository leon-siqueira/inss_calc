# == Schema Information
#
# Table name: contacts
#
#  id           :bigint           not null, primary key
#  contact_type :integer          default(0)
#  value        :string
#  employee_id  :bigint           not null
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
# Indexes
#
#  index_contacts_on_employee_id  (employee_id)
#
# Foreign Keys
#
#  fk_rails_...  (employee_id => employees.id)
class Contact < ApplicationRecord
  belongs_to :employee

  # Enums
  enum :contact_type, { phone: 1, email: 2, whatsapp: 3 } # TODO: create a table to show what those values stand for in the database

  # Validations
  validates :value, presence: true
  validates :contact_type, presence: true
end
