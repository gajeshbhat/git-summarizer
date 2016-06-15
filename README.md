# git-summarizer

A simple Ruby CLI tool to summarize git repositories.

[![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)](https://github.com/gajeshbhat/git-summarizer)
[![Ruby](https://img.shields.io/badge/ruby-2.0%2B-red.svg)](https://www.ruby-lang.org/)

## Installation

Clone this repository and run:

```bash
bundle install
```

## Usage

From within a git repository, run:

```bash
ruby bin/git-summarizer
```

This will display:
- Version information
- File count (Ruby, Markdown, and text files)
- Line count
- Last commit information

### Output Formats

**Text Output (default):**
```
Git Repository Summary
=====================
Version: 0.2.0
Files: 9
Lines: 383
Last commit: c9793a4 refactor: improve CLI architecture...
```

**JSON Output:**
```bash
ruby bin/git-summarizer --json
```
```json
{
  "version": "0.2.0",
  "repository": {
    "files": 9,
    "lines": 383,
    "last_commit": "c9793a4 refactor: improve CLI architecture..."
  },
  "generated_at": "2016-04-01 12:00:00"
}
```

## Options

- `--help`, `-h`: Show help message
- `--version`, `-v`: Show version
- `--json`: Output summary in JSON format

## Requirements

- Ruby 2.0+
- Git

## Development

Run tests with:

```bash
rake test
# or
ruby test/test_smoke.rb
```

Run the tool directly:

```bash
rake run
# or
ruby bin/git-summarizer
```

## License

MIT License - see LICENSE file for details.
