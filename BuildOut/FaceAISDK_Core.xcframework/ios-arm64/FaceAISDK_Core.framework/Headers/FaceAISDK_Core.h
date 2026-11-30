//
//  FaceAISDK_Core.h
//  FaceAISDK_Core
//
//  Created by anylife on 2025/11/11.
//

#import <Foundation/Foundation.h>
//#import "silent/SilentLiveEngineWrapper.h" // 确保文件名与你上传的文件一致

//! Project version number for FaceAISDK_Core.
FOUNDATION_EXPORT double FaceAISDK_CoreVersionNumber;

//! Project version string for FaceAISDK_Core.
FOUNDATION_EXPORT const unsigned char FaceAISDK_CoreVersionString[];

// In this header, you should import all the public headers of your framework using statements like #import <FaceAISDK_Core/PublicHeader.h>

#ifdef __OBJC__
NS_ASSUME_NONNULL_BEGIN
@interface FAISDKInterpreterRuntime : NSObject
+ (nullable id)interpreterWithModelData:(NSData *)modelData error:(NSError **)error
    NS_SWIFT_NAME(makeInterpreter(modelData:));
+ (nullable NSData *)outputFromInterpreter:(id)interpreter input:(NSData *)input error:(NSError **)error
    NS_SWIFT_NAME(run(_:input:));
@end
NS_ASSUME_NONNULL_END
#endif
