require 'rails_helper'

RSpec.describe ShippingAddressesController, type: :controller do
  let(:user) { create(:user) }
  before { sign_in user }

  describe "POST #create" do
    it "creates a new resource" do
      post :create, params: {{ resource: {{ name: "Test" }} }}
      expect(response).to be_redirect
    end
  end
end
