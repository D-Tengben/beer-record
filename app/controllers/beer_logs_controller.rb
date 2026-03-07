class BeerLogsController < ApplicationController
  before_action :set_beer_log, only: %i[ show edit update destroy ]

  # GET /beer_logs or /beer_logs.json
  
  def index
  # @beer_logs = BeerLog.all ではなく、自分のに限定
  @beer_logs = current_user.beer_logs.order(drunk_at: :desc)
  end

  # GET /beer_logs/1 or /beer_logs/1.json
  def show
  end

  # GET /beer_logs/new
  def new
    @beer_log = BeerLog.new
  end

  # GET /beer_logs/1/edit
  def edit
  end

  # POST /beer_logs or /beer_logs.json
  def create
    # @beer_log = BeerLog.new ではなく、ログインユーザーに紐付けて作成
    @beer_log = current_user.beer_logs.build(beer_log_params)
    # ...以下、if @beer_log.save などはそのまま

    respond_to do |format|
      if @beer_log.save
        format.html { redirect_to @beer_log, notice: "Beer log was successfully created." }
        format.json { render :show, status: :created, location: @beer_log }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @beer_log.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /beer_logs/1 or /beer_logs/1.json
  def update
    respond_to do |format|
      if @beer_log.update(beer_log_params)
        format.html { redirect_to @beer_log, notice: "Beer log was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @beer_log }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @beer_log.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /beer_logs/1 or /beer_logs/1.json
  def destroy
    @beer_log.destroy!

    respond_to do |format|
      format.html { redirect_to beer_logs_path, notice: "Beer log was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_beer_log
      @beer_log = BeerLog.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def beer_log_params
      params.expect(beer_log: [ :drunk_at, :name, :amount, :place, :rating, :comment, :companion ])
      # 最後に :image を追加
      params.require(:beer_log).permit(:drunk_at, :name, :amount, :place, :rating, :comment, :companion, :image)
    end

    def beer_log_params
      # 新しく追加した項目（brand_name, location_type, 各評価項目, pairing）をすべて許可リストに加えます
      params.require(:beer_log).permit(
        :drunk_at, 
        :name, 
        :amount, 
        :place, 
        :rating, 
        :comment, 
        :companion, 
        :image,
        :brand_name,      # 銘柄名
        :location_type,   # 飲んだ場所（選択肢）
        :shop_name,       # 店名
        :bitterness,      # 苦味
        :sweetness,       # 甘味
        :acidity,         # 酸味
        :body,            # コク
        :aroma,           # 香り
        pairing: []       # ペアリング（複数選択なので配列形式で許可）
      )
    end
end
