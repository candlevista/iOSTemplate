Pod::Spec.new do |s|
  s.name         = "JJSPods" #名字 不用改
  s.version      = "1.0.0" # 版本号 上传的时候要用到，不用改
  s.license      = "MIT"  #开源协议
  s.author       = { "ld.peng" => "pld691208@gmail.com" } #作者信息
  s.homepage     = "http://EXAMPLE/JJSShare" #可访问的项目主页
  s.source       = { :path => "./JJSPods" } #项目地址
  s.summary      = "集成常用的分享方法." #简短介绍
  s.requires_arc = true    # 支持ARC吗
  s.platform     = :ios, '9.0' # 最低支持的平台
  s.static_framework = true  # 是否使用静态库。如果podfile指明了use_frameworks!命令，但是pod仓库需要使用静态库则需要设置
  s.source_files = 'JJSPods/**/*.{h,m,swift}'  # 当前目录及其子目录下的所有.m和.h文件
  s.public_header_files = "JJSPods/**/*.h"
  s.resources    = "JJSPods/**/*.{xib,bundle,storyboard,html,css,js}" # 加上xcassets会无法编译
  s.public_header_files = 'JJSPods/**/*.h' #公开头文件地址
  s.swift_versions = ['5.0', '5.1', '5.2']
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.vendored_frameworks = 'JJSPods/**/*.framework'
  s.vendored_libraries  = 'JJSPods/**/*.a'
end
