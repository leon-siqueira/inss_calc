module EmployeesHelper
  def contact_icon(contact_type)
    case contact_type
    when "phone"
      "bi-telephone"
    when "email"
      "bi-envelope"
    when "whatsapp"
      "bi-whatsapp"
    else
      "bi-chat"
    end
  end
end
