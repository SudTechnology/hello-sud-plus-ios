require 'xcodeproj'
require 'fileutils'
raise 'Usage: ruby make-project.rb REPOSITORY_ROOT TEMPORARY_WORK_DIRECTORY' unless ARGV.length == 2
fixtures = File.expand_path(File.dirname(__FILE__))
root = File.expand_path(ARGV[1])
repo = File.expand_path(ARGV[0])
FileUtils.mkdir_p(root)
wrapper = "#{repo}/project/SUDGIWrapper"
helper = "#{repo}/project/SudGameHelper"
mj = "#{repo}/project/Example/HelloSudPlus/Pods/MJExtension"
sdk = "#{repo}/project/SUDSDK/SUDGI.xcframework/ios-arm64_x86_64-simulator"
raise 'Real SDK simulator headers not found' unless File.file?("#{sdk}/SUDGI.framework/Headers/SUDGI-umbrella.h")
raise 'MJExtension sources not installed' unless File.file?("#{mj}/MJExtension/MJExtension.h")
project_path = "#{root}/CoreDuoValidation.xcodeproj"
FileUtils.rm_rf(project_path) if File.exist?(project_path)
p = Xcodeproj::Project.new(project_path)
app = p.new_target(:application, 'CoreDuoHost', :ios, '15.0')
tests = p.new_target(:unit_test_bundle, 'SUDPlusCoreDuoTests', :ios, '17.0')
tests.add_dependency(app)
[app, tests].each do |target|
  target.build_configurations.each do |c|
    c.build_settings.merge!({
      'PRODUCT_NAME'=>target.name,
      'PRODUCT_BUNDLE_IDENTIFIER'=>"tech.sud.validation.#{target.name}",
      'GENERATE_INFOPLIST_FILE'=>'YES',
      'CLANG_ENABLE_MODULES'=>'YES',
      'CLANG_ENABLE_OBJC_ARC'=>'YES',
      'CLANG_MODULES_AUTOLINK'=>'NO',
      'GCC_PREFIX_HEADER'=>"#{fixtures}/Prefix.h",
      'OTHER_CFLAGS'=>['$(inherited)', '-fno-autolink'],
      'OTHER_LDFLAGS'=>['$(inherited)', '-ObjC', '-framework', 'Foundation', '-framework', 'UIKit', '-framework', 'CoreFoundation', '-framework', 'CoreData', '-framework', 'CoreGraphics'],
      'FRAMEWORK_SEARCH_PATHS'=>['$(inherited)', sdk, '$(PLATFORM_DIR)/Developer/Library/Frameworks'],
      'HEADER_SEARCH_PATHS'=>[wrapper, "#{wrapper}/Decorator", "#{wrapper}/Model", "#{wrapper}/State", helper, mj],
      'TARGETED_DEVICE_FAMILY'=>'1,2',
      'LD_RUNPATH_SEARCH_PATHS'=>['$(inherited)', '@executable_path/Frameworks', '@loader_path/Frameworks'],
      'ENABLE_DEBUG_DYLIB'=>'NO'
    })
  end
end
app.build_configurations.each do |c|
  c.build_settings['INFOPLIST_FILE']="#{fixtures}/Host-Info.plist"
  c.build_settings['INFOPLIST_KEY_UILaunchScreen_Generation']='YES'
  c.build_settings['INFOPLIST_KEY_UISupportedInterfaceOrientations']='UIInterfaceOrientationPortrait UIInterfaceOrientationLandscapeRight UIInterfaceOrientationLandscapeLeft'
end
sources=["#{fixtures}/Host.m", "#{fixtures}/UnusedSDKService.m", "#{wrapper}/Decorator/SudFSMMGDecorator.m", "#{helper}/SudGameBaseEventHandler.m", *Dir["#{wrapper}/Model/*.m"], *Dir["#{wrapper}/State/*.m"], *Dir["#{mj}/MJExtension/*.m"]]
sources.each { |path| app.source_build_phase.add_file_reference(p.main_group.new_file(path)) }
tests.source_build_phase.add_file_reference(p.main_group.new_file("#{fixtures}/SUDPlusCoreDuoTests.m"))
tests.build_configurations.each do |c|
  c.build_settings['TEST_HOST']='$(BUILT_PRODUCTS_DIR)/CoreDuoHost.app/CoreDuoHost'
  c.build_settings['BUNDLE_LOADER']='$(TEST_HOST)'
  c.build_settings['OTHER_LDFLAGS']+=['-framework', 'XCTest']
end
p.save
s=Xcodeproj::XCScheme.new
s.add_build_target(app);s.add_build_target(tests);s.add_test_target(tests);s.set_launch_target(app)
s.save_as(p.path,'SUDPlusCoreDuoTests')
puts project_path
