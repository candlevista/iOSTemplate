source 'https://github.com/CocoaPods/Specs.git'
workspace 'iOSTemplate.xcworkspace'

#install! 'cocoapods',
#disable_input_output_paths: true,
#generate_multiple_pod_projects: true,
#incremental_installation: true

platform :ios, '10.0'
#use_frameworks!
#use_modular_headers!
use_frameworks! :linkage => :static
install! 'cocoapods', :disable_input_output_paths => true

# ruby语法
# target数组 如果有新的target直接加入该数组
targetsArray = ['iOSTemplate']
# 循环
targetsArray.each do |t|
  target t do
    pod 'Masonry'
    pod 'YTKNetwork'
    pod 'MJRefresh'
    pod 'IQKeyboardManager'
    pod 'YYKit'
    pod 'MBProgressHUD'
    pod 'DZNEmptyDataSet'
    pod 'YBAttributeTextTapAction'
    pod 'ReactiveCocoa', '~> 2.5'
    pod 'iCarousel'
    pod 'SDWebImage', '~> 5.8.4'
    # pod 'EasyReact'
    # pod 'Yoga'
     pod 'YogaKit', '1.19.0'
    pod 'IGListKit', '~> 4.0.0'
    pod 'SwiftyJSON', '~> 4.0'
    pod 'BaiduMapKit', '6.5.5'
    pod 'BMKLocationKit', '2.0.6'
    
    pod 'JJSPods',    :path => './JJSPods',   :inhibit_warnings => false
    pod 'Test2',      :path => './Test2',     :inhibit_warnings => false
    pod 'Resource',   :path => './Resource',  :inhibit_warnings => false    
  end
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '11.0'
    end
  end
end
