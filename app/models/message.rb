class Message < ApplicationRecord
  belongs_to :user
  validates_presence_of :body
  scope :custom_display, -> { order(:created_at).last(20) }
end
