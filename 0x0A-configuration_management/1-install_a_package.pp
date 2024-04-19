#This code will install flask from pip3 using Puppet

package { 'python3-pip':
  ensure => installed,
}

exec { 'install_flask':
  command => '/usr/bin/pip3 install Flask==2.1.0',
  path    => ['/usr/bin', '/usr/local/bin'],
  creates => '/usr/local/lib/python3.8/dist-packages/flask/__init__.py',  # Path to check if Flask is already installed
  require => Package['python3-pip'],  # Ensure python3-pip package is installed first
}