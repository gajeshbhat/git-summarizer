require 'rake/testtask'

Rake::TestTask.new(:test) do |t|
  t.libs << "test"
  t.libs << "lib"
  t.test_files = FileList["test/**/test_*.rb"]
end

begin
  require 'rubocop/rake_task'
  RuboCop::RakeTask.new
rescue LoadError
  # RuboCop not available
end

task :default => :test

desc "Run the CLI tool"
task :run do
  system("ruby bin/git-summarizer")
end

desc "Run all quality checks"
task :quality => [:test, :rubocop]
