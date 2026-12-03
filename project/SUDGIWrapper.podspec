Pod::Spec.new do |s|
  s.name             = 'SUDGIWrapper'
  s.version          = '1.6.1'
  s.summary          = 'SUDGI game state models and app/game interaction helpers.'
  s.homepage         = 'https://github.com/SudTechnology/SudMGPWrapper'
  s.license          = { :type => 'MIT', :file => 'SUDGIWrapper/LICENSE' }
  s.author           = { 'sud.tech' => 'dev@sud.tech' }
  s.source       = {:path => '.'}
  s.frameworks = 'Foundation', 'UIKit'
  s.requires_arc = true
  s.ios.deployment_target = '15.0'
  s.pod_target_xcconfig = { 'PRODUCT_BUNDLE_IDENTIFIER' => 'tech.sud.SUDGIWrapper' }

  s.subspec 'SUDGIWrapper' do |ss|
    ss.public_header_files = 'SUDGIWrapper/**/*.h'
    ss.source_files = [
      'SUDGIWrapper/*.{h,m,mm,cpp,c,hpp,cc,swift}',
      'SUDGIWrapper/Decorator/**/*.{h,m,mm,cpp,c,hpp,cc,swift}',
      'SUDGIWrapper/Model/**/*.{h,m,mm,cpp,c,hpp,cc,swift}',
      'SUDGIWrapper/State/**/*.{h,m,mm,cpp,c,hpp,cc,swift}',
    ]
    ss.dependency 'MJExtension', '~> 3.4.1'
    ss.dependency 'SUDGI'
  end
end
