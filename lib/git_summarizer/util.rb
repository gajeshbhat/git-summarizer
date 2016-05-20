module GitSummarizer
  module Util
    def self.sh(command)
      result = `#{command}`.strip
      result.empty? ? "0" : result
    end

    def self.file_count
      result = sh("find . -type f \\( -name '*.rb' -o -name '*.md' -o -name '*.txt' \\) 2>/dev/null | wc -l")
      result.to_i
    end

    def self.line_count
      result = sh("find . -type f \\( -name '*.rb' -o -name '*.md' -o -name '*.txt' \\) | xargs wc -l 2>/dev/null | tail -1")
      return 0 if result.empty? || result == "0"
      result.split.first.to_i
    end

    def self.last_commit
      result = sh("git log -1 --pretty=format:'%h %s (%an, %ar)' 2>/dev/null")
      result.empty? ? "No commits found" : result
    end

    def self.in_git_repo?
      system("git rev-parse --git-dir > /dev/null 2>&1")
    end

    def self.repository_name
      result = sh("basename `git rev-parse --show-toplevel` 2>/dev/null")
      result.empty? ? "unknown" : result
    end
  end
end
