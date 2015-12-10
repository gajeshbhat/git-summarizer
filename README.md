# git-summarizer

A simple Ruby CLI tool to summarize git repositories.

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
- File count
- Line count  
- Last commit information

## Options

- `--help`, `-h`: Show help message
- `--version`, `-v`: Show version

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
