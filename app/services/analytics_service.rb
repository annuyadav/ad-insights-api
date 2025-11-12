class AnalyticsService
  def initialize(tenant)
    @tenant = tenant
    @realtime_store = RealtimeStoreClient.new(tenant)
    @warehouse = WarehouseClient.new(tenant)
  end

  def click_count(campaign_id:, from:, to:, resolution:)
    if recent_data?(from, to)
      @realtime_store.fetch_clicks(campaign_id: campaign_id, from: from, to: to, resolution: resolution)
    else
      @warehouse.fetch_clicks(campaign_id: campaign_id, from: from, to: to, resolution: resolution)
    end
  end

  private

  def recent_data?(from, to)
    return true if from.blank? || to.blank?
    Time.parse(to) > 1.hour.ago
  rescue
    true
  end
end
