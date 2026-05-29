class Admin::TraditionalUsesController < Admin::BaseController
  before_action :set_traditional_use, only: %i[edit update destroy]

  def index
    @traditional_uses = TraditionalUse.all.includes(:traditional_use_category)
  end

  def new
    @traditional_use = TraditionalUse.new
  end

  def create
    @traditional_use = TraditionalUse.new(traditional_use_params)
    if @traditional_use.save
      redirect_to admin_traditional_uses_path, notice: "内容创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @traditional_use.update(traditional_use_params)
      redirect_to admin_traditional_uses_path, notice: "内容更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @traditional_use.destroy
    redirect_to admin_traditional_uses_path, notice: "内容已删除。"
  end

  private

  def set_traditional_use
    @traditional_use = TraditionalUse.find_by_id_or_slug!(params[:id])
  end

  def traditional_use_params
    params.require(:traditional_use).permit(:title, :summary, :content, :traditional_use_category_id, :slug, :meta_title, :meta_description, :meta_keywords)
  end
end
