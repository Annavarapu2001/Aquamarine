require 'rails_helper'

RSpec.describe UsersController, type: :controller do
  let(:user) { create(:user) }
  before { sign_in user }

  describe "GET #show" do
    it "returns a success response" do
      get :show, params: {{ id: 1 }}
      expect(response).to be_successful
    end
  end
end
