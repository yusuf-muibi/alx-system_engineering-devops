#This code will install flask from pip3 using Puppet

exec { 'puppet-link':
  command => '/usr/bin/apt-get -y install puppet-lint -v 2.5.0',
}