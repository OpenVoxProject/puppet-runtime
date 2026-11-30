#####
# Component release information:
#   https://rubygems.org/gems/public_suffix
#   https://github.com/weppos/publicsuffix-ruby/blob/main/CHANGELOG.md
#####
component 'rubygem-public_suffix' do |pkg, _settings, _platform|
  ### Maintained by update_gems automation ###
  pkg.version '7.1.0'
  pkg.sha256sum '065ce917c650e71ed3b79f29f950cc64bcec8bf360baf664e0d850a8f3d79db9'
  ### End automated maintenance section ###

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
