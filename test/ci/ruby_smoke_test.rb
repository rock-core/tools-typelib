# frozen_string_literal: true

# Loads the installed Ruby bindings and copies std::vector values (empty and filled),
# run by the GitHub CI after installation

require "typelib"

registry = Typelib::Registry.new
Typelib::Registry.add_standard_cxx_types(registry)
vector_t = registry.create_container("/std/vector", "/int32_t")
empty = vector_t.new
empty.zero!
copy = empty.dup # copying an empty std::vector
raise "copy of empty vector not empty" unless copy.size == 0 # rubocop:disable Style/ZeroLengthPredicate

full = vector_t.new
full.zero!
full.push(1)
full.push(2)
raise "copy mismatch" unless full.dup.to_a == [1, 2]

puts "Ruby bindings OK (Ruby #{RUBY_VERSION})"
