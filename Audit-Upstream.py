"""Read-only checks against the pinned Dyson Cube Project 1.0.5 checkout."""
from pathlib import Path
import json
import re
import subprocess

root = Path(__file__).resolve().parent
port = root / "dyson_cube_marrow"
up = root / "build/upstream"
pin = "13c01e04e324ad08d430a280e045f1399b499e6b"


def check(condition, detail):
    if not condition:
        raise ValueError(detail)


def text(path):
    return path.read_text(encoding="utf-8-sig")


def git(*args):
    return subprocess.check_output(["git", "-C", str(up), *args], text=True).strip()


check(git("rev-parse", "HEAD") == pin, "Wrong reference revision")
check(not git("status", "--porcelain", "--", "src"), "Modified upstream sources")
java = {p.stem: text(p) for p in (up / "src/main/java").rglob("*.java")}
print("Pinned reference", pin, len(java), "Java classes")
sounds = Path("assets/dysoncubeproject/sounds.json")
check(json.loads(text(up / "src/main/resources" / sounds)) == json.loads(text(port / sounds)), sounds)
print("Matched sound events and subtitles")
counts = {"png": 0, "ogg": 0, "translations": 0, "recipes": 0, "models": 0}
for tree in ["main", "generated"]:
    res = up / "src" / tree / "resources"
    for f in res.rglob("*"):
        rel = f.relative_to(res)
        dest = port / rel
        if f.suffix in [".png", ".ogg"]:
            check(f.read_bytes() == dest.read_bytes(), rel)
            counts[f.suffix[1:]] += 1
        elif f.suffix == ".json" and "lang" in rel.parts:
            ref, got = json.loads(text(f)), json.loads(text(dest))
            for key, val in ref.items():
                check(got.get(key) == val, (rel, key))
                counts["translations"] += 1
        elif f.suffix == ".json" and "recipe" in rel.parts:
            ref, got = json.loads(text(f)), json.loads(text(dest))
            for key in ["pattern", "result", "type"]:
                check(ref[key] == got[key], (rel, key))
            keys = {k: v["item"] if "item" in v else "#" + v["tag"] for k,v in ref["key"].items()}
            check(keys == got["key"], rel)
            counts["recipes"] += 1
        elif "models" in rel.parts and "block" in rel.parts and f.suffix == ".json":
            if f.stem.endswith("_controller") or f.stem == "em_railejector_projectile":
                continue
            check(json.loads(text(f)) == json.loads(text(dest)), rel)
            counts["models"] += 1
        elif f.suffix == ".json" and "advancement" in rel.parts:
            ref, got = json.loads(text(f)), json.loads(text(dest))
            if "recipes" in rel.parts:
                ref.pop("neoforge:conditions")
                cond = ref["criteria"]["has_the_recipe"]["conditions"]
                cond["recipes"] = cond.pop("recipe")
            check(ref == got, rel)
            counts["advancements"] = counts.get("advancements", 0) + 1
print("Matched", counts)
check(counts["recipes"] == 6 and counts["models"] >= 6, "Incomplete reference")

structure = text(port / "structure.blood")
actual = {int(i): [float(x.strip().removesuffix("f64")) for x in coords.split(",")]
          for i, coords in re.findall(r"index == (\d+)u32 \{ return \[([^]]+)\]", structure)}
boxes = []
for controller in ["EMRailEjector", "RayReceiver"]:
    src = java[controller + "ControllerBlock"].split("CONTROLLER_LOCAL_SHAPE")[0]
    for coords in re.findall(r"Block\.box\(([^)]+)\)", src):
        boxes.append([sum(float(n) for n in x.split("+")) for x in coords.split(",")])
check(len(boxes) == len(actual) == 20, "Shape inventory")
for i, box in enumerate(boxes):
    check(box == actual[i], ("source box", i))
print("Matched 20 source boxes before clipping")
names = re.findall(r"public static int (\w+) = ([\d_]+);", java["Config"])
fields = ["max_sails", "ratio", "per_sail", "receiver_rate", "receiver_buffer", "ejector_buffer", "ejector_cost"]
defaults = text(port / "lib.blood").split("pub fn defaults()")[1].split("}")[0]
config = text(port / "config.blood")
check(len(names) == len(fields), "Configuration inventory")
for (name, value), field in zip(names, fields):
    check('"' + name + '"' in config and re.search(r"\b" + field + r":\s*" + str(int(value)) + "u32", defaults), name)
print("Matched seven setting names and default values")
for source, target in [("hologram","hologram"), ("holo_hex","receiver_hex"),
                       ("rail_beam","rail_beam"), ("rail_electric","rail_electric")]:
    shader = next((up / "src/main").rglob(source + ".fsh"))
    def body(f):
        return re.sub(r"\s+", "", re.sub(r"//[^\n]*", "", text(f))).split("voidmain()", 1)[1]
    same = body(shader) == body(root / "shaders" / (target + ".frag"))
    print(target, "fragment main", "matches" if same else "differs - inspect adaptation")
print("These checks do not run the game or verify draw calls, timing, or pixels.")

projectile = "em_railejector_projectile.json"
source = next((up / "src/main/resources").rglob(projectile))
check(json.loads(text(source)) == json.loads(text(root / "pending-models" / projectile)), projectile)
print("Projectile model in packaged assets:", bool(list((port / "assets").rglob(projectile))))
print("Receiver and launch shader pairs:")
for name in ["hologram", "receiver_hex", "rail_beam", "rail_electric"]:
    for stage in ["vert", "frag"]:
        shader = port / "assets/dysoncubeproject/data" / f"{name}.{stage}.bin"
        data = shader.read_bytes()
        check(data[:4] == bytes.fromhex("03022307") and 20 <= len(data) <= 16384, shader)
    print(name, "SPIR-V headers and size OK")
for name in ["SubscribeDysonGuiAddon","UnsubscribeDysonGuiAddon"]:
    print(name, "Java dimensions", re.findall(r"return (\d+);", java[name]))
screen = text(port / "screen.blood")
check("if subscription_hover(mx,my,bx,by,i)" in screen and
      "let size = if i == 0u8 { 16.0f32 } else { 14.0f32 }" in screen and
      "addon_hover(mx,my,bx,by,size,size)" in screen, "subscription bounds")
print("Blood subscription bounds: 16 and 14")

# The Java lambda is named post, but it is registered on Pre.
check("LevelTickEvent.Pre.class" in java["DysonCubeProject"], "level tick phase")
tick = text(port / "lifecycle.blood").split("priv fn level_pass(", 1)[1].split("priv fn tick_machines", 1)[0]
steps = ["menu_server(ev.game_time%4i64 == 0i64)", "advancement_tick(c)", "generate_index(c)", "tick_machines(c,ev.dim)"]
check([tick.index(step) for step in steps] == sorted(tick.index(step) for step in steps), "pre-level operation order")
print("Matched pre-level operation order within the server callback")
