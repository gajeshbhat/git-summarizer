#!/usr/bin/env ruby

require 'minitest/autorun'
require_relative '../lib/git_summarizer'

class TestSmoke < Minitest::Test
  def test_version_output
    output = `ruby bin/git-summarizer --version`
    assert_includes output, "git-summarizer"
    assert_includes output, GitSummarizer::VERSION
  end

  def test_help_output
    output = `ruby bin/git-summarizer --help`
    assert_includes output, "Usage:"
    assert_includes output, "git-summarizer"
  end

  def test_basic_summary_output
    output = `ruby bin/git-summarizer`
    assert_includes output, "Git Repository Summary"
    assert_includes output, "Version:"
    assert_includes output, "Files:"
    assert_includes output, "Lines:"
    assert_includes output, "Last commit:"
  end

  def test_util_sh_method
    result = GitSummarizer::Util.sh("echo 'test'")
    assert_equal "test", result
  end

  def test_in_git_repo_detection
    assert GitSummarizer::Util.in_git_repo?, "Should detect we're in a git repo"
  end

  def test_json_output
    output = `ruby bin/git-summarizer --json`
    require 'json'
    data = JSON.parse(output)
    assert data.key?("version")
    assert data.key?("repository")
    assert data["repository"].key?("files")
    assert data["repository"].key?("lines")
    assert data["repository"].key?("last_commit")
    assert data.key?("generated_at")
  end
end
