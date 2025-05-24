FactoryBot.define do
  factory :address do
    association :employee
    street { [ "Av. Ayrton Senna", "Rua Santos Dumont", "Av. Brasil", "Rua do Ouvidor", "Rua da Consolação" ].sample }
    number { "#{rand(1..999)}" }
    neighborhood { "Bairro #{('A'..'Z').to_a.sample}" }
    city { [ "São Paulo", "Rio de Janeiro", "Belo Horizonte", "Salvador", "Brasília" ].sample }
    state { [ "SP", "RJ", "MG", "BA", "DF" ].sample }
    country { "Brasil" }
    zip { "#{rand(10000..99999)}-#{rand(100..999)}" }
  end
end
