#####
# Component release information:
#   https://rubygems.org/gems/rexml
#   https://github.com/ruby/rexml/releases
#####
component 'rubygem-rexml' do |pkg, settings, platform|
  ### Maintained by update_gems automation ###
  pkg.version '3.4.5'
  pkg.sha256sum '65533089925a7cdfd416ba865d44f5bb1d13e106a3d7f2551de678e7bcd3be24'
  ### End automated maintenance section ###

  settings["#{pkg.get_name}_remove_older_versions".to_sym] = true

  # If the platform is solaris with sparc architecture in agent-runtime-7.x project, we want to gem install rexml
  # ignoring the dependencies, this is because the pl-ruby version used in these platforms is ancient so it gets
  # confused when installing rexml. It tries to install rexml's dependency 'strscan' by building native extensions
  # but fails. We can ignore insalling that since strscan is already shipped with ruby 2 as its default gem.
  settings["#{pkg.get_name}_gem_install_options".to_sym] = '--ignore-dependencies' if platform.name =~ /solaris-(10|11)-sparc/ && settings[:ruby_version].to_i < 3

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
