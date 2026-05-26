module ActionsHelper

  extend ActiveSupport::Concern

  def message_render(message)
    render_to_string(partial: 'messages/message', locals: { message: message })
  end

end
