class InvoicesController < ApplicationController
  before_action :set_invoice, only: %i[ show edit update destroy ]

  # GET /invoices or /invoices.json
  def index
    @invoices = Invoice.all
  end

  # GET /invoices/1 or /invoices/1.json
  def show
  end

  # GET /invoices/new
  def new
    @invoice = Invoice.new
    @clients = Client.all
  end

  # GET /invoices/1/edit
  def edit
    @clients = Client.all
  end

  # POST /invoices or /invoices.json
def create
  @invoice = Invoice.new(invoice_params)
  @invoice.user = current_user   # link the invoice to the logged-in user
  @clients = Client.all          # ensure the dropdown works if save fails

  respond_to do |format|
    if @invoice.save
      format.html { redirect_to @invoice, notice: "Invoice was successfully created." }
      format.json { render :show, status: :created, location: @invoice }
    else
      format.html { render :new, status: :unprocessable_entity }
      format.json { render json: @invoice.errors, status: :unprocessable_entity }
    end
  end
end


  # PATCH/PUT /invoices/1 or /invoices/1.json
  def update
    respond_to do |format|
      if @invoice.update(invoice_params)
        format.html { redirect_to @invoice, notice: "Invoice was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @invoice }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @invoice.errors, status: :unprocessable_entity }
      end
    end
  end

  def set_clients
    @clients = Client.all
  end
  
  # DELETE /invoices/1 or /invoices/1.json
  def destroy
    @invoice.destroy!

    respond_to do |format|
      format.html { redirect_to invoices_path, notice: "Invoice was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_invoice
      @invoice = Invoice.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def invoice_params
      params.require(:invoice).permit(:client_id, :due_date, :total, :notes)
    end


end


