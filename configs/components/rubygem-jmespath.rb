#####
# Component release information:
#   https://rubygems.org/gems/jmespath
#   https://github.com/jmespath/jmespath.rb/releases
#####
component 'rubygem-jmespath' do |pkg, _settings, _platform|
  ### Maintained by update_gems automation ###
  pkg.version '1.7.0'
  pkg.sha256sum 'bc157b11bf3fd676b1156d64370f62c65d9d5a9b5dd827360957f42321d76ca7'
  ### End automated maintenance section ###

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
