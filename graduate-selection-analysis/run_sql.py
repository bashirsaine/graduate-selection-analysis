"""Load the CSV into SQLite and run every query in sql/02_analysis.sql, printing results."""
import csv, sqlite3, re, pathlib

root = pathlib.Path(__file__).parent
db = sqlite3.connect(root / "placement.db")
db.execute("DROP TABLE IF EXISTS placement")
with open(root / "data/placement.csv") as f:
    rows = list(csv.DictReader(f))
cols = list(rows[0].keys())
num = {"sl_no", "ssc_p", "hsc_p", "degree_p", "etest_p", "mba_p", "salary"}
db.execute("CREATE TABLE placement (" + ", ".join(f"{c} {'REAL' if c in num else 'TEXT'}" for c in cols) + ")")
for r in rows:
    db.execute(f"INSERT INTO placement VALUES ({','.join('?'*len(cols))})",
               [(float(r[c]) if r[c] else None) if c in num else r[c] for c in cols])
db.executescript((root / "sql/01_setup.sql").read_text())
db.commit()

text = (root / "sql/02_analysis.sql").read_text()
for block in re.split(r"\n(?=-- Q\d+\.)", text)[1:]:
    title = block.splitlines()[0]
    sql = "\n".join(l for l in block.splitlines() if not l.strip().startswith("--"))
    cur = db.execute(sql)
    print("\n" + title)
    print(" | ".join(d[0] for d in cur.description))
    for row in cur.fetchall():
        print(" | ".join(str(x) for x in row))
