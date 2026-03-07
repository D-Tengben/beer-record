class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes
end

class ApplicationController < ActionController::Base
  # この1行を追加すると、アプリ全体でログインが必須になります
  before_action :authenticate_user!
end