class PortfolioController < ApplicationController
  def index
    @items = PortfolioItem.ordered
  end
end
