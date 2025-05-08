# frozen_string_literal: true
require 'simplecov'
SimpleCov.start 'rails' do
  add_filter '/test/'
end

ENV['RAILS_ENV'] ||= 'test'
require_relative '../config/environment'
require 'rails/test_help'


class ActiveSupport::TestCase
  # Run tests in parallel with specified workers
  parallelize(workers: :number_of_processors)

  # Load all fixtures
  fixtures :all

  # Add global helper for logging in admin
  def sign_in_as(user)
    post user_session_path, params: {
      user: {
        email: user.email,
        password: 'password123' # match the fixture password
      }
    }
  end
end
