class RealTime < ApplicationRecord
  after_create_commit do
    broadcast_prepend_to "real_times"
  end
end
