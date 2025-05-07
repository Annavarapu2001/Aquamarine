require 'rails_helper'

RSpec.describe WishlistController, type: :controller do
  let(:user) { create(:user) }
  before { sign_in user }

  describe "GET #index" do
    it "returns a success response" do
      get :index
      expect(response).to be_successful
    end
  end

  describe "DELETE #destroy" do
    it "deletes a resource" do
      delete :destroy, params: {{ id: 1 }}
      expect(response).to be_redirect
    end
  end
end

