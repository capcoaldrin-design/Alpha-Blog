class ArticlesController < ApplicationController
  # it will get the set_article method below and it will put the method in the show, edit,
  # update, and destroy method
  before_action :set_article, only: [ :show, :edit, :update, :destroy ]
  def show
    # params[:id] - it gets the id number in the web address
  end

  def index
    @articles = Article.all
  end

  def new
    @article = Article.new
  end

  def edit
  end

  def create
    # it require the article key and permitting the title and description to be used in creating a new article object.
    @article = Article.new(article_params)
    @article.user = User.first
    # inspect will show you all of the column fields of article
    # render plain: @article.inspect
    if @article.save
      flash[:notice] = "Article was created successfully."
      # it will redirect to the show page and use the id that was created.
      redirect_to @article
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @article.update(article_params)
      flash[:notice] = "Article was updated successfully."
      redirect_to @article
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article.destroy
    # it will redirect to the articles list page which is index.html.erb
    redirect_to articles_path
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :description)
  end
end
