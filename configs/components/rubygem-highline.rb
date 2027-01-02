#####
# Component release information:
#   https://rubygems.org/gems/highline
#   https://github.com/JEG2/highline/blob/master/Changelog.md
#####
component 'rubygem-highline' do |pkg, settings, _platform|
  ### Maintained by update_gems automation ###
  pkg.version '3.1.4'
  pkg.sha256sum '85a81f96bc36d777fa85b315f87f71e9badeb03d51fb9c3ae939ae3012a564c5'
  ### End automated maintenance section ###

  instance_eval File.read('configs/components/_base-rubygem.rb')

  # Overwrite the base rubygem's default GEM_HOME with the vendor gem directory
  # shared by puppet and puppetserver. Fall-back to gem_home for other projects.
  pkg.environment 'GEM_HOME', (settings[:puppet_gem_vendor_dir] || settings[:gem_home])
end
