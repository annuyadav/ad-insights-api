require 'rails_helper'

RSpec.describe Api::V1::AdsController, type: :request do
  before do
    TenantConfig.create!(name: 'Demo', api_key: 'token123')
  end

  it 'returns clicks' do
    get '/api/v1/ad/camp123/clicks', headers: { 'Authorization' => 'Bearer token123' }
    expect(response).to have_http_status(:ok)
    json = JSON.parse(response.body)
    expect(json).to have_key('total_clicks')
  end
end
