#####
# Component release information:
#   https://rubygems.org/gems/minitar
#   https://github.com/halostatue/minitar/blob/main/CHANGELOG.md
#####
component 'rubygem-minitar' do |pkg, _settings, _platform|
  ### Maintained by update_gems automation ###
  pkg.version '1.2.1'
  pkg.sha256sum '296f1482fa5e12da3fc0230a261efbaf10c995d2e5c8ed7129507a864a8a55a9'
  ### End automated maintenance section ###

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
