class ArticlesController < ApplicationController
  # it will get the set_article method below and it will put the method in the show, edit,
  # update, and destroy method
  before_action :set_article, only: [ :show, :edit, :update, :destroy ]
  # it will use the require_user method at the application controller for all of the methods
  # inside the ArticlesController except for show and index method.
  before_action :require_user, except: [ :show, :index ]
  # the require_same_user method should be put before require_user method for it to be work.
  # since the ruby execute the code from top to bottom
  # this method should check if the user and article's owner is the same.
  before_action :require_same_user, only: [ :edit, :update, :destroy ]
  def show
    # params[:id] - it gets the id number in the web address
  end

  def index
    @articles = Article.paginate(page: params[:page], per_page: 5)
  end

  def new
    @article = Article.new
  end

  def edit
  end

  def create
    # it require the article key and permitting the title and description to be used in creating a new article object.
    @article = Article.new(article_params)
    @article.user = current_user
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
    params.require(:article).permit(:title, :description, category_ids: [])
  end

  def require_same_user
        if current_user != @article.user && !current_user.admin?
          flash[:alert] = "You can only delete or edit your own article!!"
          redirect_to @article
        end
  end
end
