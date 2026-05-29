class Admin::CharityEducationsController < Admin::BaseController
  before_action :set_charity_education, only: %i[edit update destroy]

  def index
    @charity_educations = CharityEducation.all.includes(:charity_education_category)
  end

  def new
    @charity_education = CharityEducation.new
  end

  def create
    @charity_education = CharityEducation.new(charity_education_params)
    if @charity_education.save
      redirect_to admin_charity_educations_path, notice: "内容创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @charity_education.update(charity_education_params)
      redirect_to admin_charity_educations_path, notice: "内容更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @charity_education.destroy
    redirect_to admin_charity_educations_path, notice: "内容已删除。"
  end

  private

  def set_charity_education
    @charity_education = CharityEducation.find_by_id_or_slug!(params[:id])
  end

  def charity_education_params
    params.require(:charity_education).permit(:title, :summary, :content, :charity_education_category_id, :slug, :meta_title, :meta_description, :meta_keywords)
  end
end
