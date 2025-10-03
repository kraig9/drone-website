module Admin
  class PortfolioItemsController < BaseController
    before_action :set_portfolio_item, only: [:show, :edit, :update, :destroy]

    def index
      @items = PortfolioItem.order(:position)
    end

    def show
    end

    def new
      @item = PortfolioItem.new
    end

    def edit
    end

    def create
      @item = PortfolioItem.new(portfolio_item_params)
      if @item.save
        redirect_to admin_portfolio_item_path(@item), notice: 'Portfolio item created.'
      else
        render :new, status: :unprocessable_entity
      end
    end

    def update
      if @item.update(portfolio_item_params)
        redirect_to admin_portfolio_item_path(@item), notice: 'Portfolio item updated.'
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @item.destroy
      redirect_to admin_portfolio_items_path, notice: 'Portfolio item deleted.'
    end

    private

    def set_portfolio_item
      @item = PortfolioItem.find(params[:id])
    end

    def portfolio_item_params
  params.require(:portfolio_item).permit(:title, :description, :alt, :external_url, :position, :featured, media: [])
    end
  end
end
