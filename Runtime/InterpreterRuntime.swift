import Foundation
import ObjectiveC
import TensorFlowLite

// CocoaPods compiles this file against the consumer's TensorFlowLiteSwift module.
// Only Objective-C objects cross the boundary to the precompiled SDK.
@objc(FAISDKInterpreterRuntime)
final class InterpreterRuntime: NSObject {
    private static var modelBytesKey: UInt8 = 0

    @objc(interpreterWithModelData:error:)
    static func makeInterpreter(modelData: Data) throws -> AnyObject {
        guard !modelData.isEmpty else { throw InterpreterError.failedToLoadModel }

        // TensorFlow Lite borrows the model buffer, including tensor names, for the
        // interpreter's lifetime. Keep the exact backing bytes alive across the Obj-C bridge.
        let modelBytes = NSData(data: modelData)
        let borrowedData = Data(
            bytesNoCopy: UnsafeMutableRawPointer(mutating: modelBytes.bytes),
            count: modelBytes.length,
            deallocator: .none
        )
        var options = Interpreter.Options()
        options.threadCount = 4
        options.isXNNPackEnabled = true
        let interpreter = try Interpreter(modelData: borrowedData, options: options, delegates: [])
        objc_setAssociatedObject(interpreter, &modelBytesKey, modelBytes, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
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
