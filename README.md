<div align="center">

# asdf-meta [![Build](https://github.com/jtzero/asdf-meta/actions/workflows/build.yml/badge.svg)](https://github.com/jtzero/asdf-meta/actions/workflows/build.yml) [![Lint](https://github.com/jtzero/asdf-meta/actions/workflows/lint.yml/badge.svg)](https://github.com/jtzero/asdf-meta/actions/workflows/lint.yml)

[meta](https://github.com/gitkb/meta) plugin for the [asdf version manager](https://asdf-vm.com).

</div>

# Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

# Dependencies

**TODO: adapt this section**

- `bash`, `curl`, `tar`, and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).
- `SOME_ENV_VAR`: set this environment variable in your shell config to load the correct version of tool x.

# Install

Plugin:

```shell
asdf plugin add meta
# or
asdf plugin add meta https://github.com/jtzero/asdf-meta.git
```

meta:

```shell
# Show all installable versions
asdf list-all meta

# Install specific version
asdf install meta latest

# Set a version globally (on your ~/.tool-versions file)
asdf global meta latest

# Now meta commands are available
meta --version
```

Check [asdf](https://github.com/asdf-vm/asdf) readme for more instructions on how to
install & manage versions.

# Contributing

Contributions of any kind welcome! See the [contributing guide](contributing.md).

[Thanks goes to these contributors](https://github.com/jtzero/asdf-meta/graphs/contributors)!

# License

See [LICENSE](LICENSE) © [jtzero ?](https://github.com/jtzero/)
