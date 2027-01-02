#####
# Component release information:
#   https://rubygems.org/gems/rubyzip
#   https://github.com/rubyzip/rubyzip/releases
#   https://github.com/rubyzip/rubyzip/blob/master/Changelog.md
#####
component 'rubygem-rubyzip' do |pkg, _settings, _platform|
  ### Maintained by update_gems automation ###
  pkg.version '3.10.2'
  pkg.sha256sum 'eb58572c96de851ed55f0b05eb2176b2102c1719eaab363e123f1634132b72b8'
  ### End automated maintenance section ###

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
