class TenantConfig < ApplicationRecord
  validates :name, :api_key, presence: true
end
