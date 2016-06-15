#!/usr/bin/env ruby

require 'minitest/autorun'
require 'tmpdir'
require 'fileutils'
require_relative '../lib/git_summarizer'

class TestSampleRepo < Minitest::Test
  def setup
    @original_dir = Dir.pwd
    @temp_dir = Dir.mktmpdir('git_summarizer_test')
    Dir.chdir(@temp_dir)
    
    # Initialize a git repo
    system("git init > /dev/null 2>&1")
    system("git config user.name 'Test User'")
    system("git config user.email 'test@example.com'")
    
    # Create some sample files
    File.write('README.md', "# Test Project\n\nThis is a test.\n")
    File.write('main.rb', "#!/usr/bin/env ruby\n\nputs 'Hello, World!'\n")

    # Make the lib directory and create helper file
    FileUtils.mkdir_p('lib')
    File.write('lib/helper.rb', "module Helper\n  def self.greet\n    'Hello'\n  end\nend\n")
    
    # Add and commit files
    system("git add . > /dev/null 2>&1")
    system("git commit -m 'Initial commit' > /dev/null 2>&1")
  end

  def teardown
    Dir.chdir(@original_dir)
    FileUtils.rm_rf(@temp_dir)
  end

  def test_summarizer_in_sample_repo
    # Copy the git-summarizer to temp directory
    FileUtils.cp_r(File.join(@original_dir, 'bin'), '.')
    FileUtils.cp_r(File.join(@original_dir, 'lib'), '.')
    
    output = `ruby bin/git-summarizer`
    
    assert_includes output, "Git Repository Summary"
    assert_includes output, "Version: 1.0.0"
    assert_includes output, "Files:"
    assert_includes output, "Lines:"
    assert_includes output, "Last commit:"
    assert_includes output, "Initial commit"
  end

  def test_json_output_in_sample_repo
    # Copy the git-summarizer to temp directory
    FileUtils.cp_r(File.join(@original_dir, 'bin'), '.')
    FileUtils.cp_r(File.join(@original_dir, 'lib'), '.')
    
    output = `ruby bin/git-summarizer --json`
    
    require 'json'
    data = JSON.parse(output)
    
    assert_equal "1.0.0", data["version"]
    assert data["repository"]["files"] > 0
    assert data["repository"]["lines"] > 0
    assert_includes data["repository"]["last_commit"], "Initial commit"
  end

  def test_util_methods_in_sample_repo
    # Copy the git-summarizer to temp directory  
    FileUtils.cp_r(File.join(@original_dir, 'lib'), '.')
    
    assert GitSummarizer::Util.in_git_repo?
    assert GitSummarizer::Util.file_count > 0
    assert GitSummarizer::Util.line_count > 0
    assert_includes GitSummarizer::Util.last_commit, "Initial commit"
  end
end
