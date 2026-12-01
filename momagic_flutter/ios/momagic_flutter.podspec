#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint momagic_flutter.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'momagic_flutter'
  s.version          = '1.0.3-dev'
  s.summary          = 'The MoMagic Flutter SDK'
  s.description      = 'Allows you to easily add MoMagic to your flutter projects, to make sending and handling push notifications easy'
  s.homepage         = 'http://izooto.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Momagic' => 'github@datability.co' }
  s.source           = { :path => '.' }
  s.source_files     = 'momagic_flutter/Sources/momagic_flutter/**/*.{h,m,mm,swift}'
  s.resource_bundles = {'momagic_flutter_privacy' => ['momagic_flutter/Sources/momagic_flutter/PrivacyInfo.xcprivacy']}

  s.dependency 'Flutter'
  s.dependency 'MomagiciOSSDK'

  s.platform              = :ios, '15.0'
  s.ios.deployment_target = '15.0'
  s.static_framework      = true
  s.pod_target_xcconfig   = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version         = '5.0'
end
