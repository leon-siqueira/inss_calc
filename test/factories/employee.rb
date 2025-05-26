FactoryBot.define do
  factory :employee do
    transient do
      first_names { [ "João", "Maria", "José", "Ana", "Pedro", "Carla", "Antonio", "Luciana", "Carlos", "Fernanda",
                    "Marcos", "Patricia", "Roberto", "Juliana", "Paulo", "Daniela", "Marcelo", "Camila" ] }
      last_names { [ "Silva", "Santos", "Oliveira", "Souza", "Pereira", "Costa", "Rodrigues", "Almeida", "Ferreira",
                   "Lima", "Ribeiro", "Gomes", "Martins", "Araújo", "Carvalho", "Nunes", "Alves", "Cardoso", "Vieira" ] }
    end

    name { "#{first_names.sample} #{last_names.sample}" }

    dob { Date.today - rand(18..65).years - rand(0..365).days }

    salary { rand(1320.00..15000.00).round(2) }

    discount { (salary * rand(0.08..0.14)).round(2) }

    trait :true_discount do
      discount { InssDiscount.calculate(salary) }
    end

    trait :with_documents do
      after(:create) do |employee|
        create(:document, :rg, employee: employee)
        create(:document, :cpf, employee: employee)
        create(:document, :nis, employee: employee)
      end
    end

    trait :with_address do
      after(:create) do |employee|
        create(:address, employee: employee)
      end
    end

    trait :with_contacts do
      after(:create) do |employee|
        create(:contact, :phone, employee: employee)
        create(:contact, :email, employee: employee)
        create(:contact, :whatsapp, employee: employee)
      end
    end

    trait :with_all_associations do
      with_documents
      with_address
      with_contacts
    end

    factory :employee_with_all_associations, traits: [ :with_all_associations ]
  end
end
