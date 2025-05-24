FactoryBot.define do
  factory :document do
    association :employee
    doc_type { :rg }
    number { "#{rand(10000000..99999999)}" } # Random 8-digit number as string

    # Use traits_for_enum to automatically create traits for each enum value
    traits_for_enum :doc_type

    # Custom number formats for different document types
    after(:build) do |document|
      case document.doc_type.to_s
      when "rg"
        document.number = "#{rand(10000000..99999999)}" # 8-digit RG
      when "cpf"
        document.number = "#{rand(10000000000..99999999999)}" # 11-digit CPF
      when "nis"
        document.number = "#{rand(10000000000..99999999999)}" # 11-digit NIS/PIS
      end
    end
  end
end
