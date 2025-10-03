class ContactsController < ApplicationController
  def create
    @contact = Contact.new(contact_params)

    respond_to do |format|
      if @contact.save
        # enqueue notification to admin and acknowledgement to sender
        begin
          ContactMailer.notify_admin(@contact).deliver_later
          ContactMailer.acknowledgement(@contact).deliver_later
        rescue => e
          Rails.logger.error "Contact mailer error: #{e.message}"
        end
        format.html { redirect_to root_path, notice: "Thanks — we'll be in touch soon." }
        format.js   # renders create.js.erb
      else
        format.html do
          flash.now[:alert] = "Please fix the errors below."
          render "home/index", status: :unprocessable_entity
        end
        format.js { render :create, status: :unprocessable_entity }
      end
    end
  end

  private

  def contact_params
    params.require(:contact).permit(:name, :email, :message)
  end
end
