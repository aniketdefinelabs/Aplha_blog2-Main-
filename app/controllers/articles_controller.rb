class ArticlesController < ApplicationController
  def show
    @article = Article.find(params[:id])
  end

  def new
    @article=Article.new
  end

  def create
    @article=Article.new(params.require(:article).permit(:title, :description))
    @article.save
    redirect_to "/articles"
  end

  def index
    @articles = Article.all
  end

  def destroy
    @article=Article.find(params[:id])

    if @article!=nil
      @article.destroy
    end
    redirect_to "/deletePage"
  end

  def deletePage
    @articles=Article.all
  end

  def edit
    @article = Article.find(params[:id])
  end
def update
  @article=Article.find(params[:id])
  if @article.update(params.require(:article).permit(:title, :description))
    redirect_to "/articles"
  end
end
end
