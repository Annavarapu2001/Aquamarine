require 'rails_helper'

RSpec.describe CommentsController, type: :controller do
  let(:user) { create(:user) }
  before { sign_in user }

  describe "POST #create" do
    it "creates a new resource" do
      post :create, params: {{ resource: {{ name: "Test" }} }}
      expect(response).to be_redirect
    end
  end

  describe "DELETE #destroy" do
    it "deletes a resource" do
      delete :destroy, params: {{ id: 1 }}
      expect(response).to be_redirect
    end
  end
end
