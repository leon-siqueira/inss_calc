FactoryBot.define do
  factory :contact do
    association :employee
    contact_type { :phone } # Default to :phone instead of sampling

    # Use traits_for_enum to automatically create traits for each enum value
    traits_for_enum :contact_type

    # Custom value formats for different contact types
    after(:build) do |contact|
      case contact.contact_type.to_s
      when "phone"
        contact.value = "55#{rand(11..99)}#{rand(900000000..999999999)}"
      when "email"
        contact.value = "contato#{rand(1..999)}@exemplo.com.br"
      when "whatsapp"
        contact.value = "55#{rand(11..99)}#{rand(900000000..999999999)}"
      end
    end
  end
end
