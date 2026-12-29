// Unending Aqua | full game and demo | 0.4 | optional intermediate splits
state("Unending Aqua") {}
startup
{
    refreshRate = 100;
    settings.Add("beach", true, "Beach");
    settings.Add("hotel", true, "Hotel");
    settings.Add("hotel2", true, "Hotel 2");
    settings.Add("mall", true, "Mall");
    settings.Add("neon", true, "Neon Water Park");
    settings.Add("playground", true, "Playground");
    settings.Add("arcade", true, "Arcade");
    settings.Add("maze", true, "Maze");
    settings.Add("demoBeach", true, "Demo - Beach");
    settings.Add("demoHotel", true, "Demo - Hotel");
}
init
{
    vars.path = System.IO.Path.Combine(Environment.GetEnvironmentVariable("USERPROFILE"),
        @"AppData\LocalLow\Britney Pringle Games\Unending Aqua\Player.log");
    vars.reader = null;
    vars.scene = "";
    vars.demo = vars.elevator = false;
    vars.awaitFade = false;
    vars.pending = "";
    vars.seen = new System.Collections.Generic.HashSet<string>();
    vars.tail = "";
    vars.phase = "";
    vars.origin = "";
    vars.fresh = vars.beach = vars.door = vars.loading = false;
    vars.go = vars.finish = false;
    vars.feed = (Action<string>)(line => {
        line = System.Text.RegularExpressions.Regex.Replace(line, "<[^>]+>", "").Trim();
        // Both editions share the process name and log. The save directory also works for renamed installs.
        if (line.StartsWith("Mono path[0]")) {
            vars.demo = line.Replace((char)92, (char)47).IndexOf("/Unending Aqua Demo/", StringComparison.OrdinalIgnoreCase) >= 0;
            vars.elevator = false;
        }
        if (line.StartsWith("Processed directory ")) {
            string folder = line.Replace((char)92, (char)47);
            if (folder.EndsWith("/Unending Aqua/Saves.")) vars.demo = true;
            if (folder.EndsWith("/Unending Aqua/SaveFiles.")) vars.demo = false;
        }
        if (line.StartsWith("GameManager entered ")) {
            vars.elevator = false;
            vars.phase = line.Substring(20);
            if (vars.phase == "TitleScreenState.") {
                vars.fresh = vars.beach = vars.door = false;
            }
            // Only keep the transition hold while moving from loading into setup.
            if (vars.phase != "SetupState.") vars.awaitFade = false;
            if (vars.phase == "LoadingState.") vars.loading = true;
            else vars.door = false;
            if (vars.phase == "LoadingState." || vars.phase == "RestartState.") vars.beach = false;
        }
        if (line.StartsWith("GameManager exited ")) vars.origin = line.Substring(19);
        if (line.StartsWith("No data was found. A new game") && vars.phase == "TitleScreenState.")
            vars.fresh = true;
        if (line == "On Trigger Enter: Ending Trigger" && vars.phase == "GameplayState.")
            vars.door = true;
        if (line == "Loading Beach_Level..." && vars.loading && vars.origin == "TitleScreenState.")
            vars.beach = vars.fresh;
        // The final demo elevator fades directly into the end panel without a scene load.
        if (vars.demo && vars.scene == "Level2_Level" && vars.phase == "GameplayState.") {
            if (line == "Elevator_panel_inside turned on.") {
                vars.elevator = true;
            }
            if (vars.elevator && line == "Fade to black...") {
                vars.elevator = false;
                vars.finish = true;
            }
        }
        if (!vars.demo && line == "Loading Ending_Level..." && vars.loading && vars.door && vars.origin == "GameplayState.")
            vars.finish = true;
        // Only a forward transition from gameplay can complete a level.
        if (vars.loading && line.StartsWith("Loading ") && line.EndsWith("...")) {
            string destination = line.Substring(8, line.Length - 11);
            string[] scenes = { "Beach_Level", "Level1", "Level2_Level", "Mall_Level", "NeonPools_Level", "Playground_Level", "Arcade_Level", "Maze_Level", "Hospital_Level" };
            string[] keys = { "beach", "hotel", "hotel2", "mall", "neon", "playground", "arcade", "maze" };
            if (vars.demo) keys = new string[] { "demoBeach", "demoHotel" };
            int from = Array.IndexOf(scenes, (string)vars.scene);
            int to = Array.IndexOf(scenes, destination);
            // Both editions: keep Continue and Load Game paused until the setup fade.
            // Loading the ending save from the menu must never trigger a finish.
            if (vars.origin == "TitleScreenState." && !vars.fresh &&
                (to >= 0 || destination == "Ending_Level"))
                vars.awaitFade = true;
            if (to >= 0) {
                if (vars.origin == "GameplayState." && from >= 0 && from < keys.Length && to == from + 1) {
                    // Independent of the split checkbox and duplicate protection.
                    vars.awaitFade = true;
                    if (vars.seen.Add(keys[from])) vars.pending = keys[from];
                }
                vars.scene = destination;
            }
        }
        if (line == "GameManager exited LoadingState.") {
            vars.loading = vars.fresh = false;
        }
        // Release on the opening fade. Setup exit is the fallback if the fade is missing.
        if ((vars.phase == "SetupState." && line == "Fade in...") || line == "GameManager exited SetupState.")
            vars.awaitFade = false;
        if (vars.beach && vars.phase == "SetupState." && line == "Fade in...")
            vars.go = true;
        if (vars.go) { vars.beach = false; vars.seen.Clear(); }
    });
}
update
{
    vars.go = vars.finish = false;
    vars.pending = "";
    try {
        if (vars.reader == null) {
            var file = new System.IO.FileStream((string)vars.path, System.IO.FileMode.Open,
                System.IO.FileAccess.Read, System.IO.FileShare.ReadWrite | System.IO.FileShare.Delete);
            vars.reader = new System.IO.StreamReader(file);
            // Rebuild context on attach without firing historical events.
            string history = vars.reader.ReadToEnd();
            foreach (string row in history.Split('\n')) vars.feed(row);
            vars.go = vars.finish = false;
            vars.pending = "";
            return false;
        }
        var r = (System.IO.StreamReader)vars.reader;
        if (r.BaseStream.Length < r.BaseStream.Position) {
            r.DiscardBufferedData();
            r.BaseStream.Position = 0;
            vars.demo = vars.elevator = false;
            vars.tail = vars.phase = vars.origin = vars.scene = "";
            vars.awaitFade = vars.loading = vars.door = vars.fresh = vars.beach = false;
        }
        if (r.BaseStream.Length > r.BaseStream.Position) {
            string chunk = (string)vars.tail + r.ReadToEnd();
            string[] rows = chunk.Split('\n');
            vars.tail = rows[rows.Length-1];
            for (int i=0; i<rows.Length-1; i++) vars.feed(rows[i]);
        }
    } catch (System.IO.IOException) {
        vars.awaitFade = vars.loading = false;
        if (vars.reader != null) vars.reader.Dispose();
        vars.reader = null;
    }
}
start { return vars.go; }
split { return vars.finish || (vars.pending != "" && settings[(string)vars.pending]); }
onReset { vars.elevator = false; vars.seen.Clear(); vars.pending = ""; }
isLoading { return vars.loading || vars.awaitFade; }
exit { if (vars.reader != null) vars.reader.Dispose(); vars.reader = null; }
shutdown { if (vars.reader != null) vars.reader.Dispose(); }
