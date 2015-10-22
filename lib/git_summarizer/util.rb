module GitSummarizer
  module Util
    def self.sh(command)
      `#{command}`.strip
    end

    def self.file_count
      sh("find . -type f \\( -name '*.rb' -o -name '*.md' -o -name '*.txt' \\) | wc -l").to_i
    end

    def self.line_count
      result = sh("find . -type f \\( -name '*.rb' -o -name '*.md' -o -name '*.txt' \\) | xargs wc -l | tail -1")
      result.split.first.to_i
    end

    def self.last_commit
      sh("git log -1 --pretty=format:'%h %s (%an, %ar)'")
    end

    def self.in_git_repo?
      system("git rev-parse --git-dir > /dev/null 2>&1")
    end
  end
end
