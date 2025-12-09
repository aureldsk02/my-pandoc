# my-pandoc Interfaces Guide

This document describes the three different interfaces available in my-pandoc.

## 1. Command-Line Interface (CLI)

The traditional command-line tool for batch processing and scripting.

### Usage

```bash
./my-pandoc -i input.md -f json -o output.json
```

### Best For
- Automation and scripting
- Batch processing
- CI/CD pipelines
- Server-side conversions

### Build
```bash
make build-cli
```

---

## 2. Web Interface

A modern, browser-based interface with real-time conversion.

### Features
- Beautiful gradient design
- Side-by-side editor
- Real-time conversion
- Format auto-detection
- Built-in examples
- No client installation required

### Usage

Start the server:
```bash
make run-web
```

Then open `http://localhost:3000` in your browser.

### API Endpoint

The web server also provides a REST API:

```bash
curl -X POST http://localhost:3000/convert \
  -d "input=---\ntitle: Test\n---" \
  -d "inputFormat=markdown" \
  -d "outputFormat=json"
```

### Best For
- Quick conversions
- Sharing with non-technical users
- Remote access
- Integration with web applications

### Build
```bash
make build-web
```

---



## Comparison

| Feature | CLI | Web |
|---------|-----|-----|
| Installation | Simple | Simple |
| Interface | Terminal | Browser |
| Batch Processing | ✅ | ❌ |
| Visual Editor | ❌ | ✅ |
| Remote Access | ❌ | ✅ |
| Offline Use | ✅ | ❌ |
| Scripting | ✅ | Via API |
| User-Friendly | ⭐⭐ | ⭐⭐⭐ |

---

## Building All Interfaces

```bash
# Build everything
make build

# Or individually
make build-cli
make build-web
make build-web
```

## Running

```bash
# CLI
./my-pandoc -i input.md -f json

# Web Server
make run-web

```
