json.extract! invoice, :id, :client_id, :user_id, :invoice_number, :issue_date, :due_date, :status, :notes, :subtotal, :tax, :total, :created_at, :updated_at
json.url invoice_url(invoice, format: :json)
