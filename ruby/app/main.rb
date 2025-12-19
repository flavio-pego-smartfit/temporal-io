begin
  require "temporalio"
rescue LoadError => e
  warn "Failed to load temporalio gem: #{e}"
  exit 1
end

address = ENV.fetch("TEMPORAL_ADDRESS", "temporal:7233")
puts "Temporalio gem loaded. Target Temporal server: #{address}"

version = begin
  if defined?(Temporalio::VERSION)
    Temporalio::VERSION
  elsif defined?(Temporalio::Sdk) && Temporalio::Sdk.const_defined?(:VERSION)
    Temporalio::Sdk::VERSION
  end
rescue StandardError
  nil
end
puts "Temporalio gem version: #{version}" if version
