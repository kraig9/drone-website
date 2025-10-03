module Admin
  class ContactsController < ApplicationController
    before_action :authenticate
    before_action :set_contact, only: [:show, :destroy]

    def index
      @contacts = Contact.order(created_at: :desc).limit(200)
    end

    def show
    end

    def destroy
      @contact.destroy
      redirect_to admin_contacts_path, notice: 'Contact deleted'
    end

    private

    def set_contact
      @contact = Contact.find(params[:id])
    end

    def authenticate
      admin_user = Rails.application.credentials.dig(:admin, :user) || ENV['ADMIN_USER'] || 'admin'
      admin_pass = Rails.application.credentials.dig(:admin, :password) || ENV['ADMIN_PASS'] || 'password'

      authenticate_or_request_with_http_basic('Admin Area') do |u, p|
        ActiveSupport::SecurityUtils.secure_compare(::Digest::SHA256.hexdigest(u.to_s), ::Digest::SHA256.hexdigest(admin_user.to_s)) &
          ActiveSupport::SecurityUtils.secure_compare(::Digest::SHA256.hexdigest(p.to_s), ::Digest::SHA256.hexdigest(admin_pass.to_s))
      end
    end
  end
end
