# == Schema Information
#
# Table name: documents
#
#  id          :bigint           not null, primary key
#  doc_type    :integer          default(0)
#  number      :string
#  employee_id :bigint           not null
#  created_at  :datetime         not null
#  updated_at  :datetime         not null
#
# Indexes
#
#  index_documents_on_employee_id  (employee_id)
#
# Foreign Keys
#
#  fk_rails_...  (employee_id => employees.id)
class Document < ApplicationRecord
  belongs_to :employee

  # Enums
  enum :doc_type, { cpf: 1, rg: 2, nis: 3 } # TODO: create a table to show what those values stand for in the database

  # Validations
  validates :number, presence: true
  validates :doc_type, presence: true
end
