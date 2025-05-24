class DeviseMailer < Devise::Mailer
  layout "bootstrap_mailer"
  helper :application # gives access to all helpers defined within `application_helper`.
  include Devise::Controllers::UrlHelpers # enables the use of the routes like edit_password_url
  default template_path: "devise/mailer" # to make sure that your mailer uses the devise views

  # Override the default method to ensure correct layout is used
  def initialize(*)
    super
    # Set layout for all emails
    self.prepend_view_path "app/views"
  end

  # def devise_mail(record, action, opts = {}, &block)
  #   initialize_from_record(record)
  #   make_bootstrap_mail headers_for(action, opts), &block
  # end
end
