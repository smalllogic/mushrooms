class Admin::TestingQualitiesController < Admin::BaseController
  before_action :set_testing_quality, only: %i[edit update destroy]

  def index
    @testing_qualities = TestingQuality.all.includes(:testing_quality_category)
  end

  def new
    @testing_quality = TestingQuality.new
  end

  def create
    @testing_quality = TestingQuality.new(testing_quality_params)
    if @testing_quality.save
      redirect_to admin_testing_qualities_path, notice: "内容创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @testing_quality.update(testing_quality_params)
      redirect_to admin_testing_qualities_path, notice: "内容更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @testing_quality.destroy
    redirect_to admin_testing_qualities_path, notice: "内容已删除。"
  end

  private

  def set_testing_quality
    @testing_quality = TestingQuality.find_by_id_or_slug!(params[:id])
  end

  def testing_quality_params
    params.require(:testing_quality).permit(:title, :summary, :content, :testing_quality_category_id, :slug, :meta_title, :meta_description, :meta_keywords)
  end
end
