from pathlib import Path
import sqlite3
root=Path(__file__).resolve().parent
with sqlite3.connect(root/'sql/peoplelens.sqlite') as conn:
    for statement in (root/'sql/analysis.sql').read_text().split(';'):
        if statement.strip():
            cursor=conn.execute(statement)
            print(statement.strip())
            print(' | '.join(x[0] for x in cursor.description))
            for row in cursor: print(' | '.join(map(str,row)))
            print()
