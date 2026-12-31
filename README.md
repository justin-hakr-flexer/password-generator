# Password generator

A small Bash script that makes strong random passwords.

## Install

```bash
git clone https://github.com/justin-hakr-flexer/password-generator.git
cd password-generator
```

It needs Bash and a system with `/dev/urandom`, such as Linux.

## Usage

```bash
./genpass.sh        # 16 characters (the default)
./genpass.sh 24     # any length from 4 to 9999
```

## Rules

- Every password has at least one lowercase letter, one capital letter, one number and one symbol.
- No character is used twice in passwords of up to 81 characters. Longer ones have to reuse characters, but never put the same one side by side.
- The symbols used are `!@#$%^&*()_+=?.,:;-`

## How it works

The randomness comes from `/dev/urandom`, the operating system's cryptographically secure random source. The script keeps only the allowed characters, skips any already used, and starts over if a required kind of character is missing.

## License

[MIT](LICENSE)
