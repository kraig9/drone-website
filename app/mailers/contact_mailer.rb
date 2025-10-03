class ContactMailer < ApplicationMailer
  default from: -> { Rails.application.credentials.dig(:smtp, :from) || ENV['SMTP_FROM'] || 'no-reply@example.com' }

  def notify_admin(contact)
    @contact = contact
    admin_email = Rails.application.credentials.dig(:admin, :email) || ENV['ADMIN_NOTIFY_EMAIL'] || Rails.application.credentials.dig(:smtp, :from) || ENV['SMTP_FROM']
    mail(to: admin_email, subject: "New contact from #{@contact.name}")
  end

  def acknowledgement(contact)
    @contact = contact
    mail(to: @contact.email, subject: "Thanks for contacting us")
  end
end
