# my-pandoc

A modern, enhanced document converter inspired by Pandoc. Converts between XML, JSON, and Markdown formats with a clean, extensible architecture.

## Features

- **Multiple Format Support**: Convert between XML, JSON, and Markdown
- **Flexible CLI**: Intuitive command-line interface with format auto-detection
- **Rich Document Model**: Supports headers, sections, lists, code blocks, links, images, and text formatting
- **Type-Safe**: Built with Haskell for robust, compile-time guarantees

## Installation

### Prerequisites

- [Stack](https://docs.haskellstack.org/en/stable/README/) (Haskell build tool)
- GHC (Glasgow Haskell Compiler) - installed automatically by Stack
- GTK+ 3 (for GUI only): `brew install gtk+3` on macOS or `apt-get install libgtk-3-dev` on Linux

### Build from Source

```bash
# Clone the repository
git clone https://github.com/aureldsk02/my-pandoc.git
cd my-pandoc

# Build all interfaces (CLI, Web, GUI)
make build

# Or build individually
make build-cli   # Command-line interface
make build-web   # Web server

# Run tests
make test

# Install globally
make install
```

## Usage

### 1. Command-Line Interface (CLI)

```bash
# Basic conversion
./my-pandoc -i input.md -f json -o output.json

# Auto-detect input format from file extension
./my-pandoc -i document.xml -f markdown

# Output to stdout
./my-pandoc -i input.json -f xml

# Specify input format explicitly
./my-pandoc -i document.txt -e markdown -f json -o output.json
```

**Command-Line Options:**
- `-i, --input INPUT`: Input document file (required)
- `-o, --output OUTPUT`: Output document file (optional, defaults to stdout)
- `-e, --input-format FORMAT`: Input format (optional, auto-detected from extension)
- `-f, --output-format FORMAT`: Output format (required)

### 2. Web Interface

Start the web server:

```bash
make run-web
# Or directly: ./my-pandoc-web
```

Then open your browser at `http://localhost:3000`

**Features:**
- Beautiful, modern web interface
- Real-time conversion
- Format auto-detection
- Built-in examples
- No installation needed for end users



### Supported Formats

- `xml` - XML format
- `json` - JSON format
- `markdown` - Markdown format

## Document Structure

The converter uses a rich internal document model:

- **Document**: Contains header and body
- **Header**: Title, author, date metadata
- **Body**: Collection of sections and paragraphs
- **Containers**: Sections, lists, code blocks
- **Elements**: Text (with bold/italic/code), links, images

## Development

```bash
# Build
make build

# Run tests
make test

# Clean build artifacts
make clean

# Full rebuild
make re
```

## Project Structure

```
my-pandoc/
├── app/
│   └── Main.hs           # CLI entry point
├── src/
│   ├── Lib.hs            # Core document model
│   ├── Conf.hs           # Configuration parser
│   ├── ConfUtils.hs      # Configuration utilities
│   ├── Decode.hs         # Format decoders
│   └── Encode.hs         # Format encoders
├── test/
│   └── Spec.hs           # Test suite
├── package.yaml          # Package configuration
├── stack.yaml            # Stack configuration
└── Makefile              # Build automation
```

## Improvements Over Original

### Core Enhancements
- Updated project structure and naming conventions
- Enhanced README with comprehensive documentation
- Improved Makefile with additional targets (test, install, run-web, run-gui)
- Modernized package metadata
- Better code organization
- Improved format auto-detection (by content and file extension)
- Better error messages

### New Interfaces
- **Web Interface**: Beautiful browser-based UI with real-time conversion
- **REST API**: HTTP endpoint for programmatic access

### Additional Features
- Example documents in `/examples` directory
- CI/CD workflow with GitHub Actions
- Comprehensive documentation (see INTERFACES.md)
- Error handling module
- Enhanced .gitignore

## Contributing

Contributions are welcome! Feel free to:

- Report bugs
- Suggest new features
- Submit pull requests
- Improve documentation

## License

MIT License - see [LICENSE](LICENSE) file for details

## Acknowledgments

Based on the original MyPandoc project by Thibaut Hebert--Henriette, Raphaël Mabille, and Léa Allain.
