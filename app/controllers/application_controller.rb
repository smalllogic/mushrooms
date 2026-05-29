class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :set_meta_tags

  def set_meta_tags(options = {})
    @meta_tags ||= {}
    @meta_tags.merge!(options)
  end
end
