"""Reference model: checks practice-data.csv and the synthetic cases."""
import csv

FIELDS = ["reset", "enable", "input_a", "input_b"]

def evaluate(row):
    for f in FIELDS:
        if row[f] == "":
            return f"REJECT missing {f}"
        if row[f] not in ("0", "1"):
            return f"REJECT non-binary {f}"
    r, en, a, b = (int(row[f]) for f in FIELDS)
    return "0" if r else str(en & a & b)

passed = 0
rows = list(csv.DictReader(open("practice-data.csv")))
for row in rows:
    got = evaluate(row)
    ok = got == row["expected_output"]
    passed += ok
    print(row["case_id"], "expected", row["expected_output"], "observed", got, "PASS" if ok else "FAIL")
print(f"{passed}/{len(rows)} passed")

for cid, vals, exp in [("V01", ("0","1","1","1"), "1"),
                       ("V02", ("0","1","","1"), "REJECT missing input_a"),
                       ("V03", ("0","1","2","1"), "REJECT non-binary input_a")]:
    got = evaluate(dict(zip(FIELDS, vals)))
    print(cid, "expected", exp, "| observed", got, "PASS" if got == exp else "FAIL")
