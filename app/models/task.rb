class Task < ApplicationRecord
  enum :status, { pending: "pending", doing: "doing", done: "done" }, default: "pending"

  validates :title, presence: true, length: { minimum: 3 }
  validates :status, presence: true, inclusion: { in: statuses.keys }
end
