#####
# Component release information:
#   https://rubygems.org/gems/net-ssh
#   https://github.com/net-ssh/net-ssh/blob/master/CHANGES.txt
#####
component 'rubygem-net-ssh' do |pkg, settings, _platform|
  ### Maintained by update_gems automation ###
  pkg.version '8.2.0'
  pkg.sha256sum '9ccb5e49b007a7d0050980c708e3f178769edfe710379a5d92d32fa97eda31c3'
  ### End automated maintenance section ###

  # net-ssh 8.0.0 and later depend on version 3.2.0 or later of the openssl
  # gem. Ruby 3.2 ships version 3.1, so those releases fail to install there.
  # Hold the Ruby 3.2 runtime at 7.3.10. Other projects follow the version
  # maintained above.
  if settings[:ruby_version] == '3.2'
    pkg.version '7.3.10'
    pkg.sha256sum '8b54591acc8f9dbb63cd906add66a816c302f950cf92137b14155e809abea472'
  end

  instance_eval File.read('configs/components/_base-rubygem.rb')
end
