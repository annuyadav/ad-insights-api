class RealtimeStoreClient
  def initialize(tenant)
    @tenant = tenant
  end

  def fetch_clicks(campaign_id:, from:, to:, resolution:)
    # Replace with real Cassandra/DynamoDB queries; mocked for now
    { campaign_id: campaign_id, count: rand(100..5000), source: 'realtime' }
  end
end
