// Copyright 2025–2026 Skip

/// Utility type used to provide an `AnyHashable` equivalent to Kotlin, where the underlying type
/// is not necessarily bridged.
public final class SwiftHashable: Hashable, CustomStringConvertible {
    private let hashable: AnyHashable
    private let describer: () -> String

    public init<T>(_ value: T, description: (() -> String)? = nil) where T : Hashable {
        self.value = value
        // Cast through Any so a non-nil optional and its wrapped value share the same base,
        // equality and hash. AnyHashable(value) alone can preserve the optional wrapper.
        self.hashable = (self.value as? AnyHashable) ?? AnyHashable(value)
        self.describer = description ?? { String(describing: value) }
    }

    public let value: Any

    /// Unwrap the value if it is `AnyHashable` to its base value.
    public var base: Any {
        return hashable.base
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(hashable)
    }

    public static func ==(lhs: SwiftHashable, rhs: SwiftHashable) -> Bool {
        return lhs.hashable == rhs.hashable
    }

    public var description: String {
        return self.describer()
    }
}

extension SwiftHashable: BridgedToKotlin, BridgedFinalClass {
    private static let Java_class = try! JClass(name: "skip.bridge.SwiftHashable")

    public static func fromJavaObject(_ obj: JavaObjectPointer?, options: JConvertibleOptions) -> Self {
        guard let obj else {
            return SwiftHashable(nil as AnyHashable?) as! Self
        }
        let ptr = SwiftObjectPointer.peer(of: obj, options: options)
        return ptr.pointee()!
    }

    public func toJavaObject(options: JConvertibleOptions) -> JavaObjectPointer? {
        let Swift_peer = SwiftObjectPointer.pointer(to: self, retain: true)
        return try! Self.Java_class.create(ctor: Self.Java_constructor_methodID, options: options, args: [Swift_peer.toJavaParameter(options: options)])
    }

    private static let Java_constructor_methodID = Java_class.getMethodID(name: "<init>", sig: "(J)V")!
}

@_cdecl("Java_skip_bridge_SwiftHashable_Swift_1release")
public func SwiftHashable_Swift_release(_ Java_env: JNIEnvPointer, _ Java_target: JavaObjectPointer, _ Swift_peer: SwiftObjectPointer) {
    Swift_peer.release(as: SwiftHashable.self)
}

@_cdecl("Java_skip_bridge_SwiftHashable_Swift_1hashCode")
public func SwiftHashable_Swift_hashCode(_ Java_env: JNIEnvPointer, _ Java_target: JavaObjectPointer, _ Swift_peer: SwiftObjectPointer) -> Int64 {
    let hashable: SwiftHashable = Swift_peer.pointee()!
    return Int64(hashable.hashValue)
}

@_cdecl("Java_skip_bridge_SwiftHashable_Swift_1equals")
public func SwiftHashable_Swift_equals(_ Java_env: JNIEnvPointer, _ Java_target: JavaObjectPointer, _ Swift_peer: SwiftObjectPointer, _ other: SwiftObjectPointer) -> Bool {
    let hashable: SwiftHashable = Swift_peer.pointee()!
    let other: SwiftHashable? = other.pointee()
    return hashable == other
}

@_cdecl("Java_skip_bridge_SwiftHashable_Swift_1description")
public func SwiftHashable_Swift_description(_ Java_env: JNIEnvPointer, _ Java_target: JavaObjectPointer, _ Swift_peer: SwiftObjectPointer) -> JavaString {
    let hashable: SwiftHashable = Swift_peer.pointee()!
    return hashable.description.toJavaObject(options: [])!
}

@_cdecl("Java_skip_bridge_SwiftHashable_Swift_1projectionImpl")
public func SwiftHashable_Swift_projectionImpl(_ Java_env: JNIEnvPointer, _ Java_target: JavaObjectPointer, _ options: Int32) -> JavaObjectPointer {
    let projection = SwiftHashable.fromJavaObject(Java_target, options: JConvertibleOptions(rawValue: Int(options)))
    let factory: () -> Any = { projection }
    return SwiftClosure0.javaObject(for: factory, options: [])!
}

#if SKIP

// SKIP @nobridge
public final class SwiftHashable: SwiftPeerBridged, skip.lib.SwiftProjecting {
    var Swift_peer: SwiftObjectPointer = SwiftObjectNil

    public init(Swift_peer: SwiftObjectPointer) {
        self.Swift_peer = Swift_peer
    }

    deinit {
        Swift_release(Swift_peer)
        Swift_peer = SwiftObjectNil
    }
    // SKIP EXTERN
    private func Swift_release(Swift_peer: SwiftObjectPointer)

    public override func Swift_peer() -> SwiftObjectPointer {
        return Swift_peer
    }

    public override func equals(other: Any?) -> Bool {
        if !(other is SwiftHashable) {
            return false
        }
        return Swift_equals(Swift_peer, other.Swift_peer())
    }
    // SKIP EXTERN
    private func Swift_equals(Swift_peer: SwiftObjectPointer, other: SwiftObjectPointer) -> Bool

    public override func hashCode() -> Int {
        return Swift_hashCode(Swift_peer).toInt()
    }
    // SKIP EXTERN
    private func Swift_hashCode(Swift_peer: SwiftObjectPointer) -> Int64

    public override func toString() -> String {
        return Swift_description(Swift_peer)
    }
    // SKIP EXTERN
    private func Swift_description(Swift_peer: SwiftObjectPointer) -> String

    public override func Swift_projection(options: Int) -> () -> Any {
        return Swift_projectionImpl(options)
    }
    // SKIP EXTERN
    private func Swift_projectionImpl(options: Int) -> () -> Any
}

#endif
