#!/usr/bin/env ruby
require "typelib"

# Relative to the current address space: Ruby >= 3.3 reserves a lot of it
# at startup without using it
vm_size = File.read("/proc/self/status")[/^VmSize:\s+(\d+) kB/, 1]
Process.setrlimit(:AS, (Integer(vm_size) * 1024) + (300 * 1024**2))

registry = Typelib::CXXRegistry.new

double_vector_t = registry.create_container "/std/vector", "/double"
particle_t = registry.create_compound "/C" do |c|
    c.add "f", double_vector_t
end
particle_vector_t = registry.create_container "/std/vector", particle_t

internal = particle_t.new(f: [0] * 100_000)
10.times do |i|
    vector = particle_vector_t.new
    10.times do
        vector.push internal
    end
end
