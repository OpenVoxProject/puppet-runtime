#####
# Component release information:
#   https://rubygems.org/gems/rexml
#   https://github.com/ruby/rexml/releases
#####
component 'rubygem-rexml' do |pkg, settings, platform|
  ### Maintained by update_gems automation ###
  pkg.version '3.4.8'
  pkg.sha256sum 'bea035564803d2b68ec88d389c0adfc04f425ce1367b10e50b6eda70622ad5ee'
  ### End automated maintenance section ###

  settings["#{pkg.get_name}_remove_older_versions".to_sym] = true

  # If the platform is solaris with sparc architecture in agent-runtime-7.x project, we want to gem install rexml
  # ignoring the dependencies, this is because the pl-ruby version used in these platforms is ancient so it gets
  # confused when installing rexml. It tries to install rexml's dependency 'strscan' by building native extensions
  # but fails. We can ignore insalling that since strscan is already shipped with ruby 2 as its default gem.
  settings["#{pkg.get_name}_gem_install_options".to_sym] = '--ignore-dependencies' if platform.name =~ /solaris-(10|11)-sparc/ && settings[:ruby_version].to_i < 3

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
