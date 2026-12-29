# Bootstrap scripts

## MacOs

```shell
SETUP="$HOME/base"

curl -fsSL --create-dirs \
  -o "$SETUP/host-init/macos.sh" \
  https://raw.githubusercontent.com/luishenriquejm/host-init/main/macos.sh
```

```shell
bash "$SETUP/host-init/macos.sh" mac-mini
```
