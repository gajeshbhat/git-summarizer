require 'json'

module GitSummarizer
  module Reporters
    class JSON
      def self.generate(data)
        {
          version: data[:version],
          repository: {
            files: data[:files],
            lines: data[:lines],
            last_commit: data[:last_commit]
          },
          generated_at: Time.now.strftime("%Y-%m-%d %H:%M:%S")
        }.to_json
      end
    end
  end
end
