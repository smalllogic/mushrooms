class Admin::MushroomSourcesController < Admin::BaseController
  before_action :set_mushroom_source, only: %i[edit update destroy]

  def index
    @mushroom_sources = MushroomSource.all.includes(:mushroom_source_category)
  end

  def new
    @mushroom_source = MushroomSource.new
  end

  def create
    @mushroom_source = MushroomSource.new(mushroom_source_params)
    if @mushroom_source.save
      redirect_to admin_mushroom_sources_path, notice: "内容创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @mushroom_source.update(mushroom_source_params)
      redirect_to admin_mushroom_sources_path, notice: "内容更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @mushroom_source.destroy
    redirect_to admin_mushroom_sources_path, notice: "内容已删除。"
  end

  private

  def set_mushroom_source
    @mushroom_source = MushroomSource.find_by_id_or_slug!(params[:id])
  end

  def mushroom_source_params
    params.require(:mushroom_source).permit(:title, :summary, :content, :mushroom_source_category_id, :slug, :meta_title, :meta_description, :meta_keywords)
  end
end
