class AdMetricsSerializer
  def initialize(data)
    @data = data
  end

  def as_json(*)
    {
      campaign_id: @data[:campaign_id],
      total_clicks: @data[:count],
      source: @data[:source],
      retrieved_at: Time.now.utc
    }
  end
end
