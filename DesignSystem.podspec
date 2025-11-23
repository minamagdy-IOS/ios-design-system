Pod::Spec.new do |s|
  s.name         = 'DesignSystem'
  s.version      = '1.0.0'
  s.summary      = 'A design system for iOS applications.'
  s.description  = 'DesignSystem provides UI components and utilities for consistent design across iOS apps.'
  s.homepage     = 'http://gitlab.awqaf.gov.sa/mobile-app/ios-mobile-app/ios-design-system.git'
  s.license      = { :type => 'MIT', :file => 'LICENSE' }
  s.author       = { 'Moamen Abd Elgawad' => 'm.mohamed.c@awqaf.gov.sa' }
  s.source       = { :git => 'http://gitlab.awqaf.gov.sa/mobile-app/ios-mobile-app/ios-design-system.git', :tag => s.version.to_s }

  s.platform     = :ios, '13.0'
  s.platform     = :osx, '10.14'
  s.platform     = :tvos, '13.0'
  s.platform     = :watchos, '6.0'

  s.source_files = 'Sources/DesignSystem/**/*.{swift,h,m}'
  s.resources    = 'Sources/DesignSystem/Resources/**/*'

  s.dependency 'FittedSheets', '~> 2.6.0'
  s.dependency 'UtilitiesKit', '~> 1.0.0' # Adjust the version according to your UtilitiesKit pod version

  s.swift_version = '5.7'
end
