module Api
  module V1
    class AdsController < ApplicationController
      before_action :authenticate_tenant!

      def clicks
        campaign_id = params[:campaign_id]
        from = params[:from]
        to = params[:to]
        resolution = params[:resolution] || 'daily'

        analytics_service = AnalyticsService.new(current_tenant)
        result = analytics_service.click_count(campaign_id: campaign_id, from: from, to: to, resolution: resolution)

        render json: AdMetricsSerializer.new(result).as_json, status: :ok
      rescue => e
        Rails.logger.error("[AdClicksError] #{e.message}\n#{e.backtrace.join("\n")}")
        render json: { error: 'Internal Server Error' }, status: :internal_server_error
      end
    end
  end
end
