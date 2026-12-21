# frozen_string_literal: true

module Judoscale
  class Report
    attr_reader :adapters, :config, :metrics, :booted_at

    def initialize(adapters, config, metrics = [], booted_at: nil)
      @adapters = adapters
      @config = config
      @metrics = metrics
      @booted_at = booted_at
    end

    def as_json
      {
        container: config.current_platform.container,
        pid: Process.pid,
        config: config.as_json,
        adapters: adapters.reduce({}) { |hash, adapter| hash.merge!(adapter.as_json) },
        metrics: metrics.map { |metric|
          [
            metric.time.to_i,
            metric.value,
            metric.identifier,
            metric.queue_name
          ]
        },
        metadata: {
          booted_at: booted_at
        }
      }
    end
  end
end
