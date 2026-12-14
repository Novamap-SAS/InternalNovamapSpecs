Pod::Spec.new do |s|

  s.name         = "NVLibAuthentication"
  s.version      = "1.14.0"
  s.author       = { "Delepine Thibaut" => "thibaut.delepine@novamap.fr" }
  s.homepage     =  'http://www.novamap.fr'

  s.license      = { :type => 'Proprietary', :file => 'LICENSE' }

  s.summary      = 'Manage the connection authorizations to the Novamap system.'
  s.description  = 'Internal component  library NOVAMAP for fully provide the access connection authorization.'

  s.source       =  { :git => "git@github.com:Novamap-SAS/nova-lib-authentication.git", :tag => s.version.to_s }
  s.platform              = :ios,
  s.ios.deployment_target = '15.0'

  s.requires_arc = true

  s.resources = 'Assets/*.*'

  s.public_header_files = 'Classes/NovaAuthentication.h',
                          'Classes/INovaAuthentication.h',
                          'Classes/NVLibAuthenticationBaseViewController.h',
			              'Classes/NVAuthenticationViewController.h',
			              'Classes/NVAppVersionCheckerViewController.h',
			              'Classes/NVAppVersionChecker.h',
                          'Classes/NVDatesIso.h',
                          'Classes/Models/Base/NVAgent.h',
                          'Classes/Models/Base/NVAppInfo.h',
                          'Classes/Models/Common/*.h',
                          'Classes/Security/*.h'

  s.source_files = 'Classes/**/*.{m,h,c}'
  s.exclude_files = 'Classes/Models/Base/*.{m,h}'

  s.subspec 'Base' do |sp|
    sp.source_files = 'Classes/Models/Base/**/*.{m,h,c}'
  end

  s.frameworks = 'LocalAuthentication'

  s.dependency 'Reachability',  '>= 3.7.7'
  s.dependency 'NVLibCore',     '~> 0.0.24'
  s.dependency 'NVLibQRReader', '~> 0.0.15'
  s.dependency 'MSAL',          '~> 2.9'

end
