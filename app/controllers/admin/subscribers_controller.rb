class Admin::SubscribersController < Admin::BaseController
  def index
    @subscribers = Subscriber.all.order(created_at: :desc)
  end

  def destroy
    @subscriber = Subscriber.find(params[:id])
    @subscriber.destroy
    redirect_to admin_subscribers_path, notice: "订阅者已删除。"
  end
end
