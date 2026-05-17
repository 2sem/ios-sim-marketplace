import json, sys

arg = sys.argv[1]
d = json.load(sys.stdin)
all_devs = [v for vals in d.get("devices", {}).values() for v in vals]
by_uuid = [v for v in all_devs if v.get("udid", "").lower() == arg.lower()]
by_name = [v for v in all_devs if arg.lower() in v.get("name", "").lower()]
match = by_uuid or by_name

if len(match) > 1 and not by_uuid:
    sys.stderr.write("Ambiguous simulator name '%s' matches:\n" % arg)
    for m in match:
        sys.stderr.write("  %s (%s)\n" % (m["name"], m["udid"]))
    print("")
else:
    print(match[0]["udid"] if match else "")
