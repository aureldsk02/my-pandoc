# Contributing to my-pandoc

Thanks for your interest in contributing! Here's how you can help.

## Development Setup

1. Install [Stack](https://docs.haskellstack.org/en/stable/README/)
2. Clone the repository
3. Run `stack build` to build the project
4. Run `stack test` to run tests

## Making Changes

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Add tests if applicable
5. Ensure all tests pass (`stack test`)
6. Commit your changes (`git commit -m 'Add amazing feature'`)
7. Push to your branch (`git push origin feature/amazing-feature`)
8. Open a Pull Request

## Code Style

- Follow standard Haskell conventions
- Use meaningful variable names
- Add comments for complex logic
- Keep functions small and focused
- Run `stack build --pedantic` to check for warnings

## Testing

- Add tests for new features
- Ensure existing tests pass
- Test with all supported formats (XML, JSON, Markdown)

## Reporting Issues

- Use the GitHub issue tracker
- Include sample input/output
- Describe expected vs actual behavior
- Include your environment details
