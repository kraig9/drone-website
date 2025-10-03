module Admin
  class BaseController < ApplicationController
    before_action :authenticate_admin!

    private

    def authenticate_admin!
      # Simple HTTP Basic Auth for admin. Replace with your auth solution if needed.
      authenticate_or_request_with_http_basic('Admin Area') do |username, password|
        # Use ENV variables in production; default is local dev friendly
        secure_user = ENV.fetch('ADMIN_USER', 'admin')
        secure_pass = ENV.fetch('ADMIN_PASSWORD', 'password')
        ActiveSupport::SecurityUtils.secure_compare(username.to_s, secure_user) &
          ActiveSupport::SecurityUtils.secure_compare(password.to_s, secure_pass)
      end
    end
  end
end
