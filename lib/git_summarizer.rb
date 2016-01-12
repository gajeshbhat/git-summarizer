require_relative 'git_summarizer/version'
require_relative 'git_summarizer/util'
require_relative 'git_summarizer/reporters/json'

module GitSummarizer
  class CLI
    def self.run(args = [])
      if args.include?('--version') || args.include?('-v')
        puts "git-summarizer #{VERSION}"
        return
      end

      if args.include?('--help') || args.include?('-h')
        show_help
        return
      end

      unless Util.in_git_repo?
        puts "Error: Not in a git repository"
        exit 1
      end

      data = {
        version: VERSION,
        files: Util.file_count,
        lines: Util.line_count,
        last_commit: Util.last_commit
      }

      if args.include?('--json')
        puts Reporters::JSON.generate(data)
      else
        puts "Git Repository Summary"
        puts "====================="
        puts "Version: #{data[:version]}"
        puts "Files: #{data[:files]}"
        puts "Lines: #{data[:lines]}"
        puts "Last commit: #{data[:last_commit]}"
      end
    end

    private

    def self.show_help
      puts <<~HELP
        git-summarizer - A simple git repository summarizer

        Usage:
          git-summarizer [options]

        Options:
          -h, --help     Show this help message
          -v, --version  Show version
          --json         Output summary in JSON format
      HELP
    end
  end
end
