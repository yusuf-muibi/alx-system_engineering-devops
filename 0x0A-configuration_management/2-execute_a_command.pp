#This code kills a process name killmenow using Puppet
exec { 'killmenow':
  command     => '/usr/bin/pkill -9 killmenow',
  refreshonly => true,
  subscribe   => File['killmenow_script'],
}

file { 'killmenow_script':
  path    => '/path/to/killmenow',
  ensure  => present,
  content => "#!/bin/bash\nwhile [[ true ]]; do sleep 2; done\n",
  mode    => '0755',
}