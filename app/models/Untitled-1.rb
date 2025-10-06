# config/environments/development.rb
Rails.application.configure do
  # ... other config ...

  config.action_mailer.delivery_method = :smtp
  config.action_mailer.raise_delivery_errors = true
  config.action_mailer.perform_caching = false

  config.action_mailer.smtp_settings = {
    address:              "smtp.gmail.com",
    port:                 587,
    domain:               "gmail.com",
    user_name:            "saptaparna.b@edstellar",      # <-- your Gmail
    password:             "ctlg wvzn wexa tdza",         # <-- Gmail App Password
    authentication:       "plain",
    enable_starttls_auto: true
  }

  # host used in email links (not strictly required for simple mails)
  config.action_mailer.default_url_options = { host: "localhost", port: 3001 }
end

