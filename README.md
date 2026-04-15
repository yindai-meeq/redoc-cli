# redoc-cli Docker運用

このリポジトリは `redoc-cli` を Docker で実行し、`./work` 内の YAML を一括で HTML 化します。`--mount type=bind` は、ホストの `./work` をコンテナの `/work` に共有する指定です。

## シェル条件

- Windows Terminal はターミナルアプリで、実際に動く構文は中で使うシェル（PowerShell / cmd / bash）に依存します。
- 以下は同じ処理をシェル別に書いた例です。

## PowerShell（Windows PowerShell）

```powershell
docker build -t redoc-cli .
docker run --rm --mount type=bind,source="$((Get-Location).Path)\work",target=/work redoc-cli
```

## Git Bash / macOS / Linux（bash, zsh など）

```bash
docker build -t redoc-cli .
docker run --rm --mount type=bind,source="$(pwd)/work",target=/work redoc-cli
```

## cmd.exe

```bat
docker build -t redoc-cli .
docker run --rm --mount type=bind,source="%cd%\work",target=/work redoc-cli
```

バインド共有: `host ./work <-> container /work`。コンテナは `/work/generate-all.sh` を実行し、`/work` 配下の `*.yaml` / `*.yml` から同名 `.html` を生成します。

`work/` はホワイトリスト運用です。Git管理対象は `work/generate-all.sh` のみで、他の YAML/HTML は `.gitignore` で除外します。

