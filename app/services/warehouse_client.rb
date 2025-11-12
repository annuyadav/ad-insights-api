class WarehouseClient
  def initialize(tenant)
    @tenant = tenant
  end

  def fetch_clicks(campaign_id:, from:, to:, resolution:)
    # Replace with real Snowflake/BigQuery queries; mocked for now
    { campaign_id: campaign_id, count: rand(5000..20000), source: 'warehouse' }
  end
end
