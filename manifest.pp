# manifest.pp - Puppet manifest for Bolt on Windows

# Include chocolatey class (module must be installed in modulepath)
include chocolatey

# Ensure directory exists
file { 'C:/puppetdemo/mydir':
  ensure => directory,
}

# Create hello.txt with content
file { 'C:/puppetdemo/hello.txt':
  ensure  => file,
  content => "Hello Puppet!\n",
  require => File['C:/puppetdemo/mydir'],
}

# Install Apache HTTP Server via Chocolatey
package { 'apache-httpd':
  ensure   => installed,
  provider => chocolatey,
  require  => Class['chocolatey'],
}
