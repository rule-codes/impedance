#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Impedance
    import Testing

    extension Allocations {
        @Test func `Impedance quotients and products, of Double, do not allocate`() {
            let force = Force.newtons(6.0)
            let pressure = Pressure.pascals(6.0)
            let velocity = Velocity.amount(2.0)
            let flow = Flow.Volume.amount(2.0)
            let density = Density.amount(2.0)
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(density * velocity) }
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) { Benchmark.consume(velocity * density) }
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(force / velocity) }
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(pressure / flow) }
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) { Benchmark.consume(pressure / velocity) }
        }
    }
#endif
