cat << 'EOF' > setup_ruby.sh
#!/bin/bash

# Install rbenv and ruby-build
brew install rbenv ruby-build

# Initialize rbenv
echo 'eval "$(rbenv init - zsh)"' >> ~/.zshrc
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"

# Install Ruby 3.2.2
rbenv install -s 3.2.2

# Set Ruby 3.2.2 as global
rbenv global 3.2.2

# Rehash shims
rbenv rehash

# Install bundler under Ruby 3.2
gem install bundler

echo "Ruby setup complete."
EOF

