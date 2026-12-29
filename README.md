# Bootstrap scripts

## MacOs

```shell
SETUP="$HOME/base"

curl -fsSL --create-dirs \
  -o "$SETUP/bootstrap/macos.sh" \
  https://raw.githubusercontent.com/luishenriquejm/host-init/main/macos.sh

bash "$SETUP/bootstrap/macos.sh" mac-mini
```
