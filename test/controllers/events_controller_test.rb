require 'rails_helper'

RSpec.describe EventsController, type: :controller do
  let(:user) { create(:user) }
  before { sign_in user }

  describe "GET #index" do
    it "returns a success response" do
      get :index
      expect(response).to be_successful
    end
  end

  describe "GET #show" do
    it "returns a success response" do
      get :show, params: {{ id: 1 }}
      expect(response).to be_successful
    end
  end

  describe "POST #create" do
    it "creates a new resource" do
      post :create, params: {{ resource: {{ name: "Test" }} }}
      expect(response).to be_redirect
    end
  end
end
