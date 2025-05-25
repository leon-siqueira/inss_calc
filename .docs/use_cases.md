# Use cases

1. Home view: This will be the main page of the site, where users can see the list of employees.
  1.1. The list will be paginated: 5 employees per page
  1.2. It'll have an option [+ add employess] on top of this main table

2. Employee form: here you can add/edit an employee
  2.1. The template must be segragated from emloyees/new.html.erb
  2.2. It must have [+ add address/contact] and [x adress/contact] buttons to add and exclude as much contacts and addresses as wanted
    2.2.1. address and contact must have its own _form.html.erb templates
  2.3. It'll send a nested `employee:{ ...employee_data, addresses: [...address_data], contacts:[...contact_data]} to the employee_controller`
  2.4. Upon changing the salary on the form it will call the employees_controller#calculate_discount action
    2.4.1. It'll be an async call
    2.4.2. It'll be debounced - will make a call after some instants of incativity of the form input
    2.4.3. The action will call a module InssDiscount.calculate(@salary) and return the discount which will be displayed on a preview for the user *(more on InssDiscount later)*
  2.5. Upon saving the employee data:
    2.5.1 The discount will be sent as 0 for the DB to keep track of the employee record
    2.5.2 On @employee.save == true, it will call CalculateInssDiscountJob passing the @employee
    2.5.3 CalculateInssDiscountJob will: read @employee's salary > Calculate its discount on InssDiscount module > save it on the DB

3. Employee details view: This will show detailed information about a specific employee.
  3.1. will be a modal, made with turbo-frame
  3.2. It'll have a [\ edit employee] and a [x delete employee] button
  3.3. It'll have a [G recalculate discount] for triggering manually the CalculateInssDiscountJob
4. Reports view: This will provide various reports related to employees, such as salary reports and document status.
  4.1. Will have insights on:
    - salary x employee age
    - salary x employee state
    - discount x salary

## *Rules for InssDiscount

- Big decimal is a **must**, because those are monetary values. Over time floating point calculations will just destroy the precision
- Salary tiers and rate according to the breifing that used data from 2024:
  - 0..1412,0 = 7,5%
  - 1412,01..2666,68 =   9%
  - 2666,69..4000,03 =  12%
  - 4000,04..7786,02 =  14%
- Calculations:
  - If salary < 1412 -> salary * rate
  - If 1412 < salary < 7786,02 -> suprassed_tier.map { (ceil(suprassed_tier) - floor(suprassed_tier)) * suprassed_tier_rate }.sum + (salary - floor(current_tier)) * rate
  - It's a progressive discount but it has a ceiling. If salary > 7786,02 the discount will keep being 908,85

<!-- Sources: https://www.contabilizei.com.br/contabilidade-online/teto-inss/ -->
<!-- Sources: https://www.contabilizei.com.br/contabilidade-online/desconto-inss/ -->
<!-- Sources for 2024 values: https://valor.globo.com/brasil/noticia/2024/01/15/tabela-inss-2024.ghtml -->
