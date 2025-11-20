import std.stdio;
import std.file;
import std.string;
import std.conv;
import std.datetime;
import std.algorithm : filter;
import std.array : array;

struct Task {
    int id;
    bool done;
    string created; // ISO string
    string text;
}

string tasksFile = "tasks.txt"; // formato simples: id|done|created|text por linha

Task[] loadTasks()
{
    Task[] tasks;
    if (!exists(tasksFile))
        return tasks;
    string data = cast(string) read(tasksFile);
    if (data.length == 0)
        return tasks;
    auto lines = splitLines(data);
    foreach (l; lines)
    {
        if (l.strip().length == 0) continue;
        auto parts = l.split('|');
        if (parts.length < 4) continue;
        Task t;
        try {
            t.id = to!int(parts[0]);
        } catch (Exception) { continue; }
        t.done = parts[1] == "1";
        t.created = parts[2];
        t.text = parts[3..$].join("|");
        tasks ~= t;
    }
    return tasks;
}

void saveTasks(Task[] tasks)
{
    string[] lines;
    foreach (t; tasks)
    {
        string line = t.id.to!string ~ "|" ~ (t.done ? "1" : "0") ~ "|" ~ t.created ~ "|" ~ t.text;
        lines ~= line;
    }
    std.file.write(tasksFile, lines.join("\n"));
}

int nextId(Task[] tasks)
{
    int maxid = 0;
    foreach (t; tasks) if (t.id > maxid) maxid = t.id;
    return maxid + 1;
}

void cmdAdd(string[] args)
{
    if (args.length < 2) {
        writeln("Uso: task add <texto da tarefa>");
        return;
    }
    auto text = args[1..$].join(" ");
    auto tasks = loadTasks();
    Task t;
    t.id = nextId(tasks);
    t.done = false;
    t.created = Clock.currTime().toISOExtString();
    t.text = text;
    tasks ~= t;
    saveTasks(tasks);
    writeln("Tarefa adicionada: [", t.id, "] ", t.text);
}

void cmdList()
{
    auto tasks = loadTasks();
    if (tasks.length == 0) {
        writeln("Nenhuma tarefa encontrada.");
        return;
    }
    foreach (t; tasks)
    {
        string mark = t.done ? "x" : " ";
        writeln("[", t.id, "] [", mark, "] ", t.text, "  (", t.created, ")");
    }
}

void cmdRemove(string[] args)
{
    if (args.length < 2) {
        writeln("Uso: task remove <id>");
        return;
    }
    int id;
    try { id = to!int(args[1]); } catch (Exception) { writeln("ID inválido"); return; }
    auto tasks = loadTasks();
    auto newTasks = tasks.filter!(t => t.id != id).array;
    if (newTasks.length == tasks.length) {
        writeln("Tarefa não encontrada: ", id);
        return;
    }
    saveTasks(newTasks);
    writeln("Tarefa removida: ", id);
}

void cmdDone(string[] args, bool markDone)
{
    if (args.length < 2) { writeln("Uso: task done|undone <id>"); return; }
    int id;
    try { id = to!int(args[1]); } catch (Exception) { writeln("ID inválido"); return; }
    auto tasks = loadTasks();
    bool found = false;
    foreach (ref t; tasks) {
        if (t.id == id) { t.done = markDone; found = true; break; }
    }
    if (!found) { writeln("Tarefa não encontrada: ", id); return; }
    saveTasks(tasks);
    writeln("Tarefa ", (markDone ? "marcada" : "desmarcada"), ": ", id);
}

void cmdClear()
{
    if (exists(tasksFile)) remove(tasksFile);
    writeln("Todas as tarefas removidas.");
}

void printHelp()
{
    writeln("task - CLI simples de tarefas (exemplos)");
    writeln("Uso:");
    writeln("  task add <texto>       - adiciona uma tarefa");
    writeln("  task list              - lista tarefas");
    writeln("  task remove <id>       - remove tarefa");
    writeln("  task done <id>         - marca como concluída");
    writeln("  task undone <id>       - desmarca como concluída");
    writeln("  task clear             - remove todas as tarefas");
    writeln("  task help              - mostra esta ajuda");
}

int main(string[] args)
{
    // args[0] = bin name
    if (args.length < 2) {
        printHelp();
        return 0;
    }
    auto cmd = args[1];
    switch (cmd)
    {
        case "add": cmdAdd(args[1..$]); break;
        case "list": cmdList(); break;
        case "remove": cmdRemove(args[1..$]); break;
        case "done": cmdDone(args[1..$], true); break;
        case "undone": cmdDone(args[1..$], false); break;
        case "clear": cmdClear(); break;
        case "help": printHelp(); break;
        default: writeln("Comando desconhecido: ", cmd); printHelp(); break;
    }
    return 0;
}
