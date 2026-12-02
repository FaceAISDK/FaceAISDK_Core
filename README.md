<img src="https://badgen.net/badge/FaceAI%20SDK/%20%E5%BF%AB%E9%80%9F%E5%AE%9E%E7%8E%B0%E4%BA%BA%E8%84%B8%E8%AF%86%E5%88%AB%E5%8A%9F%E8%83%BD" />

# 本项目为版本发布Repo,不是Demo工程
# Demo工程：https://github.com/FaceAISDK/FaceAISDK_iOS


## FaceAISDK 介绍
iPhone&iPad iOS FaceAISDK is on_device Offline Face Detection 、Recognition 、Liveness Detection Anti Spoofing SDK.  
FaceAISDK_iOS SDK是设备端可完全离线不需联网实现人脸录入、活体检测、人脸识别，集成后可快速实现相关功能。  


## 集成步骤

 SDK 默认开发环境为Xcode 15.2 (Swift 5.9)，并已验证兼容至 Xcode 26.5 (Swift 6.3)。
 UI层全量采用SwiftUI构建；全面支持 iOS/iPadOS [15, 26]，也可运行搭载Apple Silicon（M系列芯片）Mac设备 

  ```
    # 1.在Podfile中添加如下依赖，请及时更新到最新版本
    pod 'FaceAISDK_Core', :git => 'https://github.com/FaceAISDK/FaceAISDK_Core.git', :tag => '2026.12.02.byeCocoaPods'
    # pod 'FaceAISDK_Core', '2026.12.02'
  ```


从 `2026.11.30.1` 起，CocoaPods 会用宿主工程的 TensorFlowLiteSwift 编译 `Runtime/InterpreterRuntime.swift`，修复相册选脸时首次推理闪退。手动集成 XCFramework 时，请把该文件加入 App 的编译目标，并保留原有依赖和模型资源。

## 其他说明 
  
  **iOS纯Swift：** https://github.com/FaceAISDK/FaceAISDK_iOS  
  **iOS OC混编：** https://github.com/FaceAISDK/FaceAISDK_iOS  
  **Android：** https://github.com/FaceAISDK/FaceAISDK_Android     
  **Flutter 插件：** https://github.com/FaceAISDK/FaceAISDK_Flutter_Plugin  
  **uniApp UTS插件** https://github.com/FaceAISDK/FaceAISDK_uniapp_UTS  
  **React Native**  https://github.com/FaceAISDK/FaceAISDK_RN  
  
  Email: FaceAISDK.Service@gmail.com   
  
  
## Android体验Demo APK下载如下  
  
<div align=center>
<img src="https://user-images.githubusercontent.com/15169396/210045090-60c073df-ddbd-4747-8e24-f0dce1eccb58.png" width = 22% />
</div>  

.  



