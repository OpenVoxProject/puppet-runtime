#####
# Component release information:
#   https://rubygems.org/gems/terminal-table
#   https://github.com/tj/terminal-table/releases
#####
component 'rubygem-terminal-table' do |pkg, _settings, _platform|
  ### Maintained by update_gems automation ###
  pkg.version '4.1.0'
  pkg.sha256sum '420b206116f1c8c68719814100ed760c57c61e12ae250f973a904b55f45c3266'
  pkg.build_requires 'rubygem-unicode-display_width'
  ### End automated maintenance section ###

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
