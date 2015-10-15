require_relative 'git_summarizer/version'
require_relative 'git_summarizer/util'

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

      puts "Git Repository Summary"
      puts "====================="
      puts "Version: #{VERSION}"
      puts "Files: #{Util.file_count}"
      puts "Lines: #{Util.line_count}"
      puts "Last commit: #{Util.last_commit}"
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
      HELP
    end
  end
end
