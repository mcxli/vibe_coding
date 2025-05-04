class Api::V1::HelloController < ApplicationController
  def index
    render json: { message: "こんにちは！Rails APIへようこそ！", status: "success", time: Time.now }
  end
end
