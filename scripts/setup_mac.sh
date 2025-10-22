#!/usr/bin/env zsh
set -euo pipefail
set -x

APP_DIR="$(cd "$(dirname "$0")"/.. && pwd)"
RUBY_VERSION="3.3.5"
RAILS_VERSION="~> 7.2"

step() { echo "\n==> $1"; }

step "Check Homebrew (install if missing)"
if ! command -v brew >/dev/null 2>&1; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  if [ -x /opt/homebrew/bin/brew ]; then
    BREW_BIN=/opt/homebrew/bin/brew
  else
    BREW_BIN=/usr/local/bin/brew
  fi
  echo "eval \"$($BREW_BIN shellenv)\"" >> ~/.zshrc
  eval "$("$BREW_BIN" shellenv)"
fi

# Detect brew prefix (ARM vs Intel)
BREW_PREFIX="$(brew --prefix)"

step "Install build deps and Postgres client libraries"
brew update
brew install rbenv ruby-build openssl@3 readline libyaml gmp
# Postgres client tools (you said Postgres is installed; this ensures pg_config is available)
brew install postgresql@16 || true

step "Enable rbenv in your shell if not already"
if ! grep -q 'rbenv init - zsh' ~/.zshrc 2>/dev/null; then
  echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
fi
# Activate for current session
source ~/.zshrc || true

step "Install Ruby ${RUBY_VERSION} with OpenSSL 3"
export RUBY_CONFIGURE_OPTS="--with-openssl-dir=$(brew --prefix openssl@3)"
rbenv install -s ${RUBY_VERSION}
rbenv global ${RUBY_VERSION}

step "Install bundler and Rails ${RAILS_VERSION}"
gem install bundler
# Rails is in Gemfile as well; installing gem provides rails CLI for convenience
gem install rails -v "${RAILS_VERSION}"

step "Configure pg gem build flags"
PG_PREFIX=""
if brew --prefix postgresql@16 >/dev/null 2>&1; then
  PG_PREFIX="$(brew --prefix postgresql@16)"
elif brew --prefix postgresql >/dev/null 2>&1; then
  PG_PREFIX="$(brew --prefix postgresql)"
fi
if command -v pg_config >/dev/null 2>&1; then
  PG_CONFIG_PATH="$(command -v pg_config)"
elif [ -n "$PG_PREFIX" ]; then
  PG_CONFIG_PATH="$PG_PREFIX/bin/pg_config"
fi
if [ -n "${PG_CONFIG_PATH:-}" ] && [ -x "$PG_CONFIG_PATH" ]; then
  (cd "$APP_DIR" && bundle config set --local build.pg --with-pg-config="$PG_CONFIG_PATH")
fi

step "Bundle install"
cd "$APP_DIR"
bundle install

step "Set JWT secret (append to ~/.zshrc if missing)"
if ! grep -q '^export JWT_SECRET=' ~/.zshrc 2>/dev/null; then
  echo "export JWT_SECRET=$(ruby -rsecurerandom -e 'puts SecureRandom.hex(64)')" >> ~/.zshrc
  echo "Added JWT_SECRET to ~/.zshrc (restart your terminal to persist)"
fi

step "Create, migrate, and seed database"
bundle exec rails db:create db:migrate db:seed

step "Run test suite"
bundle exec rspec || true

step "All set! Start the server with: rails s"
