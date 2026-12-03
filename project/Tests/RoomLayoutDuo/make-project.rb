require 'xcodeproj'
require 'fileutils'
raise 'Usage: ruby make-project.rb REPOSITORY_ROOT TEMPORARY_WORK_DIRECTORY' unless ARGV.length == 2
fixtures = File.expand_path(File.dirname(__FILE__))
repo = File.expand_path(ARGV[0])
root = File.expand_path(ARGV[1])
FileUtils.mkdir_p(root)
source = "#{repo}/project/Example/HelloSudPlus/HelloSudPlus/UI/Scenes/Base/VC/BaseSceneViewController.m"
masonry = "#{repo}/project/Example/HelloSudPlus/Pods/Masonry/Masonry"
raise 'Install Demo Pods first' unless File.file?("#{masonry}/Masonry.h")
def extract_method(source, signature)
  text = File.read(source)
  start = text.index(signature) or raise "Missing production method #{signature}"
  brace = text.index('{', start)
  depth = 1
  finish = brace + 1
  while depth > 0 && finish < text.length
    depth += 1 if text[finish] == '{'
    depth -= 1 if text[finish] == '}'
    finish += 1
  end
  raise "Unclosed production method #{signature}" unless depth == 0
  "#line #{text[0...start].count("\n") + 1} #{source.dump}\n#{text[start...finish]}"
end
signatures = ['- (void)dtLayoutViews', '- (void)changeScaleSmallMic:(BOOL)bSmall']
methods = signatures.map { |signature| extract_method(source, signature) }
generated = File.read("#{fixtures}/RoomLayoutHarness.m.in").sub('/* PRODUCTION_METHODS */', methods.join("\n\n"))
File.write("#{root}/RoomLayoutHarness.m", generated)
mic_directory = "#{repo}/project/Example/HelloSudPlus/HelloSudPlus/UI/Scenes/Base/View/Mic"
microphone_source = "#{mic_directory}/AudioMicroView.m"
audio_mic_source = "#{mic_directory}/AudioMicContentView.m"
audio_room_source = "#{repo}/project/Example/HelloSudPlus/HelloSudPlus/UI/Scenes/Audio/Controller/AudioRoomViewController.m"
microphone_text = File.read(microphone_source)
private_start = microphone_text.index('@interface AudioMicroView ()') or raise 'Missing microphone interface'
private_finish = microphone_text.index('@end', private_start) + '@end'.length
private_interface = "#line #{microphone_text[0...private_start].count("\n") + 1} #{microphone_source.dump}\n#{microphone_text[private_start...private_finish]}"
audio_mic_text = File.read(audio_mic_source)
content_start = audio_mic_text.index('@interface AudioMicContentView ()') or raise 'Missing audio microphone interface'
audio_content = "#line #{audio_mic_text[0...content_start].count("\n") + 1} #{audio_mic_source.dump}\n#{audio_mic_text[content_start..]}"
audio_room_methods = ['- (void)dtLayoutViews', '- (void)viewDidLayoutSubviews', '- (void)updateAudioMicLayoutForCurrentBounds', '- (void)roomTypeReloadContent'].map { |signature| extract_method(audio_room_source, signature) }
audio_generated = File.read("#{fixtures}/AudioRoomLayoutHarness.m.in")
  .sub('/* PRODUCTION_MICROPHONE_INTERFACE */', private_interface)
  .sub('/* PRODUCTION_MICROPHONE_METHODS */', ['- (void)dtAddViews', '- (void)dtLayoutViews', '- (void)changeScale:(BOOL)isSmall'].map { |signature| extract_method(microphone_source, signature) }.join("\n\n"))
  .sub('/* PRODUCTION_AUDIO_MIC_CONTENT */', audio_content)
  .sub('/* PRODUCTION_AUDIO_ROOM_METHODS */', audio_room_methods.join("\n\n"))
File.write("#{root}/AudioRoomLayoutHarness.m", audio_generated)
project_path = "#{root}/RoomLayoutValidation.xcodeproj"
FileUtils.rm_rf(project_path) if File.exist?(project_path)
p = Xcodeproj::Project.new(project_path)
app = p.new_target(:application, 'RoomLayoutHost', :ios, '15.0')
tests = p.new_target(:unit_test_bundle, 'RoomLayoutDuoTests', :ios, '17.0')
tests.add_dependency(app)
[app, tests].each do |target|
  target.build_configurations.each do |c|
    c.build_settings.merge!({
      'PRODUCT_NAME'=>target.name,
      'PRODUCT_BUNDLE_IDENTIFIER'=>"tech.sud.validation.#{target.name}",
      'GENERATE_INFOPLIST_FILE'=>'YES',
      'CLANG_ENABLE_MODULES'=>'YES',
      'CLANG_ENABLE_OBJC_ARC'=>'YES',
      'HEADER_SEARCH_PATHS'=>[fixtures, masonry, File.dirname(masonry), "#{repo}/project/Common/Base/Extension", "#{repo}/project/Common/BaseViews", mic_directory],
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
["#{fixtures}/Host.m", "#{root}/RoomLayoutHarness.m", "#{root}/AudioRoomLayoutHarness.m", "#{repo}/project/Common/BaseViews/BaseView.m", "#{repo}/project/Common/Base/Extension/DTUIView+Extension.m", *Dir["#{masonry}/*.m"]].each do |path|
  app.source_build_phase.add_file_reference(p.main_group.new_file(path))
end
["RoomLayoutDuoTests.m", "AudioRoomLayoutDuoTests.m"].each do |name|
  tests.source_build_phase.add_file_reference(p.main_group.new_file("#{fixtures}/#{name}"))
end
tests.build_configurations.each do |c|
  c.build_settings['TEST_HOST']='$(BUILT_PRODUCTS_DIR)/RoomLayoutHost.app/RoomLayoutHost'
  c.build_settings['BUNDLE_LOADER']='$(TEST_HOST)'
end
p.save
s = Xcodeproj::XCScheme.new
s.add_build_target(app); s.add_build_target(tests); s.add_test_target(tests); s.set_launch_target(app)
s.save_as(p.path, 'RoomLayoutDuoTests')
puts project_path
