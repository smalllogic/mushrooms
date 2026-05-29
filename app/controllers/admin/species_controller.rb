class Admin::SpeciesController < Admin::BaseController
  before_action :set_species, only: %i[edit update destroy]

  def index
    @species = Species.all.includes(:species_category)
  end

  def new
    @species = Species.new
  end

  def create
    @species = Species.new(species_params)
    if @species.save
      redirect_to admin_species_index_path, notice: "物种创建成功。"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @species.update(species_params)
      redirect_to admin_species_index_path, notice: "物种更新成功。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @species.destroy
    redirect_to admin_species_index_path, notice: "物种已删除。"
  end

  private

  def set_species
    @species = Species.find_by_id_or_slug!(params[:id])
  end

  def species_params
    params.require(:species).permit(:title, :summary, :content, :species_category_id, :slug, :meta_title, :meta_description, :meta_keywords)
  end
end
