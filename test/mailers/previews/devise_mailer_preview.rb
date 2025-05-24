# Preview all emails at http://localhost:3000/rails/mailers/devise_mailer
class DeviseMailerPreview < ActionMailer::Preview
  # Helper method to get a user for previewing

  # Preview this email at http://localhost:3000/rails/mailers/devise_mailer/confirmation_instructions
  def confirmation_instructions
    DeviseMailer.confirmation_instructions(sample_user, "faketoken123")
  end

  # Preview this email at http://localhost:3000/rails/mailers/devise_mailer/reset_password_instructions
  def reset_password_instructions
    DeviseMailer.reset_password_instructions(sample_user, "faketoken123")
  end

  # Preview this email at http://localhost:3000/rails/mailers/devise_mailer/unlock_instructions
  def unlock_instructions
    DeviseMailer.unlock_instructions(sample_user, "faketoken123")
  end

  # Preview this email at http://localhost:3000/rails/mailers/devise_mailer/email_changed
  def email_changed
    user = sample_user
    # Set the current email
    user.instance_variable_set(:@email, "current@example.com") if user.email == "test@example.com"

    # For email_changed preview, we need to simulate both scenarios:
    # 1. Email already changed
    user.instance_variable_set(:@reconfirmation_required, false)

    # If you want to preview the "email being changed" scenario instead, uncomment this:
    # user.instance_variable_set(:@reconfirmation_required, true)
    # user.instance_variable_set(:@unconfirmed_email, 'new@example.com')

    DeviseMailer.email_changed(user)
  end

  # Preview for unconfirmed email change
  def email_changing
    user = sample_user
    # Set the current email
    user.instance_variable_set(:@email, "current@example.com") if user.email == "test@example.com"

    # Setup for preview of "email being changed" scenario
    user.instance_variable_set(:@reconfirmation_required, true)
    user.instance_variable_set(:@unconfirmed_email, "new@example.com")

    DeviseMailer.email_changed(user)
  end

  # Preview this email at http://localhost:3000/rails/mailers/devise_mailer/password_change
  def password_change
    DeviseMailer.password_change(sample_user)
  end

  private

  def sample_user
    # Try to find an existing user
    user = User.first

    # If no user exists, create a new unsaved instance
    unless user
      user = User.new(
        email: "test@example.com",
        created_at: Time.current,
        updated_at: Time.current
      )
      # Devise needs an ID to work properly in some cases
      user.id = 1 if user.respond_to?(:id=)
    end

    user
  end
end
