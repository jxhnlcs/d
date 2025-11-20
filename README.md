# task-cli

CLI simples de tarefas escrito em D (para estudos).

## Estrutura

- `src/main.d` — código-fonte principal
- `dub.json` — configuração `dub`
- `run.sh` — script para Bash (ajusta code page e roda `dub run`)
- `run.ps1` — script PowerShell (ajusta code page e roda `dub run`)
- `tasks.txt` — arquivo onde as tarefas são salvas (criado em tempo de execução)

## Comandos

- `task add <texto>` — adiciona tarefa
- `task list` — lista tarefas
- `task remove <id>` — remove tarefa pelo id
- `task done <id>` — marca tarefa como concluída
- `task undone <id>` — desmarca tarefa
- `task clear` — remove todas as tarefas

## Como executar

Com `dub` (recomendado):

```bash
cd /f/Projetos/d/task-cli
# via Bash (ajusta code page e executa)
./run.sh
# ou PowerShell
powershell.exe -ExecutionPolicy Bypass -File run.ps1
```

Para passar comandos diretamente usando `dub run` (exemplo):

```bash
cd /f/Projetos/d/task-cli
# adicionar
dub run -- add "Comprar leite"
# listar
dub run -- list
```

Observação: no Windows, se vir caracteres estranhos, rode `chcp 65001` no console para UTF-8.

## Próximos exercícios sugeridos

- Adicionar marcação por prioridade e filtro na listagem.
- Persistir em JSON real e usar `std.json`.
- Adicionar testes unitários.

---

Feito para estudo.