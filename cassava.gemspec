lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'cassava/version'

Gem::Specification.new do |gem|
  gem.name          = "cassava"
  gem.version       = Cassava::VERSION
  gem.authors       = ["Kurt Stephens"]
  gem.email         = ["ks.github@kurtstephens.com"]
  gem.summary       = %q{A command-line CSV tool.}
  gem.homepage      = "https://github.com/kstephens/cassava"
  gem.license       = "MIT"

  gem.files         = `git ls-files`.split($/)
  gem.bindir        = "exe"
  gem.executables   = gem.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  gem.require_paths = ["lib"]

  gem.add_dependency 'csv'
  gem.add_dependency 'terminal-table', '~> 1.4'
end
