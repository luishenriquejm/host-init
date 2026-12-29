# Bootstrap scripts

## MacOs

```shell
SETUP="$HOME/base"

curl -fsSL --create-dirs \
  -o "$SETUP/host-config/macos.sh" \
  https://raw.githubusercontent.com/luishenriquejm/host-init/main/macos.sh
```

```shell
bash "$SETUP/host-config/macos.sh" mac-mini
```
