import Foundation
import TensorFlowLite

// CocoaPods compiles this file against the consumer's TensorFlowLiteSwift module.
// Only Objective-C objects cross the boundary to the precompiled SDK.
@objc(FAISDKInterpreterRuntime)
final class InterpreterRuntime: NSObject {
    @objc(interpreterWithModelData:error:)
    static func makeInterpreter(modelData: Data) throws -> AnyObject {
        var options = Interpreter.Options()
        options.threadCount = 4
        options.isXNNPackEnabled = true
        let interpreter = try Interpreter(modelData: modelData, options: options, delegates: [])
        try interpreter.allocateTensors()
        return interpreter
    }

    @objc(outputFromInterpreter:input:error:)
    static func run(_ object: AnyObject, input: Data) throws -> Data {
        guard let interpreter = object as? Interpreter else {
            throw CocoaError(.coderInvalidValue)
        }
        try interpreter.copy(input, toInputAt: 0)
        try interpreter.invoke()
        return try interpreter.output(at: 0).data
    }
}
