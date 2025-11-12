class ApplicationController < ActionController::API
  before_action :set_tenant_from_header

  private

  def set_tenant_from_header
    @current_tenant = TenantConfig.find_by(api_key: request.headers['Authorization']&.split(' ')&.last)
  end

  def current_tenant
    @current_tenant
  end

  def authenticate_tenant!
    render json: { error: 'Unauthorized' }, status: :unauthorized unless current_tenant
  end
end
