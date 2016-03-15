require_relative 'git_summarizer/version'
require_relative 'git_summarizer/util'
require_relative 'git_summarizer/reporters/json'

module GitSummarizer
  class CLI
    def self.run(args = [])
      cli = new(args)
      cli.execute
    end

    def initialize(args)
      @args = args
    end

    def execute
      return show_version if version_requested?
      return show_help if help_requested?
      return show_error_and_exit unless in_git_repository?

      data = collect_repository_data
      output_summary(data)
    end

    private

    def version_requested?
      @args.include?('--version') || @args.include?('-v')
    end

    def help_requested?
      @args.include?('--help') || @args.include?('-h')
    end

    def json_requested?
      @args.include?('--json')
    end

    def in_git_repository?
      Util.in_git_repo?
    end

    def show_version
      puts "git-summarizer #{VERSION}"
    end

    def show_error_and_exit
      puts "Error: Not in a git repository"
      exit 1
    end

    def collect_repository_data
      {
        version: VERSION,
        files: Util.file_count,
        lines: Util.line_count,
        last_commit: Util.last_commit
      }
    end

    def output_summary(data)
      if json_requested?
        puts Reporters::JSON.generate(data)
      else
        show_text_summary(data)
      end
    end

    def show_text_summary(data)
      puts "Git Repository Summary"
      puts "====================="
      puts "Version: #{data[:version]}"
      puts "Files: #{data[:files]}"
      puts "Lines: #{data[:lines]}"
      puts "Last commit: #{data[:last_commit]}"
    end

    def show_help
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
