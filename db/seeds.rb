require 'factory_bot'
require 'byebug'
# Create an admin user
if User.count.zero?
  FactoryBot.create(:user, email: 'admin@empresa.com.br', password: 'senha123', password_confirmation: 'senha123')
  puts 'Usuário admin criado: admin@empresa.com.br / senha123'
end

# Create sample employees with all associated data
if Employee.count.zero?
  puts 'Criando funcionários de exemplo com todos os dados associados...'

  # Nomes brasileiros comuns
  names = [
    'João Silva', 'Maria Oliveira', 'José Santos', 'Ana Souza', 'Pedro Costa',
    'Carla Pereira', 'Antonio Rodrigues', 'Luciana Almeida', 'Carlos Ferreira',
    'Fernanda Lima', 'Marcos Ribeiro', 'Patricia Gomes', 'Roberto Martins'
  ]

  # Create 10 employees with all associations
  10.times do |i|
    employee = FactoryBot.create(:employee_with_all_associations, :true_discount, name: names.sample)
    puts "Funcionário criado: #{employee.name} com documentos, endereço e contatos, e desconto calculado corretamente."
  end

  3.times do |i|
    employee = FactoryBot.create(:employee_with_all_associations, name: names.sample)
    puts "Funcionário adicional criado: #{employee.name} com todos os dados associados. Descontos aleatórios."
  end

  # Create a specific Brazilian employee for demo purposes
  joao = FactoryBot.create(:employee,
    name: 'João da Silva',
    dob: Date.new(1985, 5, 15),
    salary: 8500.00,
    discount: 350.00
  )
  # Add documents for João
  FactoryBot.create(:document, doc_type: :rg,  number: '12345678',   employee: joao)
  FactoryBot.create(:document, doc_type: :cpf, number: '12345678909', employee: joao)
  FactoryBot.create(:document, doc_type: :nis, number: '12345678901', employee: joao)

  # Add address for João
  FactoryBot.create(:address,
    street: 'Rua das Flores',
    number: '123',
    neighborhood: 'Centro',
    city: 'São Paulo',
    state: 'SP',
    country: 'Brasil',
    zip: '01001-000',
    employee: joao
  )

  # Add contacts for João
  FactoryBot.create(:contact, contact_type: :phone, value: '+5511999998888', employee: joao)
  FactoryBot.create(:contact, contact_type: :email, value: 'joao.silva@exemplo.com.br', employee: joao)
  FactoryBot.create(:contact, contact_type: :whatsapp, value: '+5511999998888', employee: joao)

  puts "Funcionário criado com dados específicos: #{joao.name}"

  puts 'Criação dos dados de seed concluída!'
end
