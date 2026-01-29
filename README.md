# MoonBit TODO App

A command-line TODO application written in MoonBit.

## Features

- Add new TODO items
- List all TODOs with completion status
- Mark TODOs as completed
- Persistent storage in JSON format

## Installation

1. Install MoonBit:
```bash
curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash
```

2. Clone this repository:
```bash
git clone https://github.com/YOUR_USERNAME/moonbit_todo_app.git
cd moonbit_todo_app
```

3. Build:
```bash
moon build
```

## Usage

### Add a TODO
```bash
moon run cmd/main -- add "Buy groceries"
```

### List all TODOs
```bash
moon run cmd/main -- list
```

### Complete a TODO
```bash
moon run cmd/main -- complete 1
```

## Example

```bash
$ moon run cmd/main -- add "Buy groceries"
Added TODO: Buy groceries

$ moon run cmd/main -- add "Walk the dog"
Added TODO: Walk the dog

$ moon run cmd/main -- list
[ ] 1. Buy groceries
[ ] 2. Walk the dog

$ moon run cmd/main -- complete 1
Task 1 marked as completed

$ moon run cmd/main -- list
[✓] 1. Buy groceries
[ ] 2. Walk the dog
```

## Development

### Running Tests
```bash
moon test
```

### Building
```bash
moon build
```

### Formatting
```bash
moon fmt
```

## Project Structure

- `moonbit_todo_app.mbt` - Core TODO logic (data structures and operations)
- `cmd/main/main.mbt` - Command-line interface
- `moonbit_todo_app_test.mbt` - Blackbox tests
- `moonbit_todo_app_wbtest.mbt` - Whitebox tests
- `todo_list.json` - Persistent storage (not tracked by git)

## Dependencies

- [moonbitlang/x](https://mooncakes.io/docs/moonbitlang/x) - System and filesystem APIs
- [moonbitlang/core](https://mooncakes.io/docs/moonbitlang/core) - JSON parsing and serialization

## License

Apache-2.0
