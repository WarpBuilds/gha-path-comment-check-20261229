import Atomics

public func increment(_ value: Int) -> Int {
    let count = ManagedAtomic(value)
    count.wrappingIncrement(ordering: .relaxed)
    return count.load(ordering: .relaxed)
}

// Synthetic iOS edit
