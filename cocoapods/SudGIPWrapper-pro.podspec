#
# Be sure to run `pod lib lint SudGIPWrapper.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'SudGIPWrapper-pro'
  s.version          = '1.6.4'
  s.summary          = 'This is a Wrapper for SudGIP SDK'
  
  # This description is used to generate tags and improve search results.
  #   * Think: What does it do? Why did you write it? What is the focus?
  #   * Try to keep it short, snappy and to the point.
  #   * Write the description between the DESC delimiters below.
  #   * Finally, don't worry about the indent, CocoaPods strips it!
  
  s.description      = 'This is a Wrapper for SudGIP SDK, To enable developers to quickly access the SudGIP SDK'

  s.homepage         = 'https://github.com/SudTechnology/SudGIPWrapper'
  s.license          = { :type => 'MIT', :file => 'SudGIPWrapper/LICENSE' }
  s.authors          = { 'sud.tech' => 'dev@sud.tech' }
  s.source       = { :git => 'https://github.com/SudTechnology/SudMGPWrapper.git', :tag => "v#{s.version}" }
  s.frameworks = 'Foundation', 'UIKit'
  s.requires_arc = true

  s.ios.deployment_target = '11.0'
  s.pod_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64'}
  s.user_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }

  s.public_header_files = 'SudGIPWrapper/**/*.h'

  s.source_files = [
    'SudGIPWrapper/*.{h,m,mm,cpp,c,hpp,cc,swift}',
    'SudGIPWrapper/Decorator/**/*.{h,m,mm,cpp,c,hpp,cc,swift}',
    'SudGIPWrapper/Model/**/*.{h,m,mm,cpp,c,hpp,cc,swift}',
    'SudGIPWrapper/State/**/*.{h,m,mm,cpp,c,hpp,cc,swift}',
  ]
  s.dependency 'SudGIP-pro'
  # json
  s.dependency 'MJExtension', '~> 3.4.1'
end
