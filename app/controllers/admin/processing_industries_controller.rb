class Admin::ProcessingIndustriesController < Admin::BaseController
  before_action :set_processing_industry, only: %i[edit update destroy]

  def index
    @processing_industries = ProcessingIndustry.all.includes(:processing_industry_category)
  end

  def new
    @processing_industry = ProcessingIndustry.new
  end

  def create
    @processing_industry = ProcessingIndustry.new(processing_industry_params)
    if @processing_industry.save
      redirect_to admin_processing_industries_path, notice: "内容创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @processing_industry.update(processing_industry_params)
      redirect_to admin_processing_industries_path, notice: "内容更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @processing_industry.destroy
    redirect_to admin_processing_industries_path, notice: "内容已删除。"
  end

  private

  def set_processing_industry
    @processing_industry = ProcessingIndustry.find_by_id_or_slug!(params[:id])
  end

  def processing_industry_params
    params.require(:processing_industry).permit(:title, :summary, :content, :processing_industry_category_id, :slug, :meta_title, :meta_description, :meta_keywords)
  end
end
