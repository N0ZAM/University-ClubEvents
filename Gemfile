source "https://rubygems.org"

ruby ">= 3.2.0"

gem "rails", "~> 8.1.0"
gem "propshaft"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 5.0"
gem "bcrypt", "~> 3.1"
gem "turbo-rails"
gem "importmap-rails"
gem "jbuilder"

group :development, :test do
  gem "debug", platforms: %i[mri windows]
end

group :test do
  gem "cucumber-rails", require: false
  gem "capybara"
  gem "selenium-webdriver"
end
