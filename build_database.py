import sqlite3
import sys

# Ensure UTF-8 output
sys.stdout.reconfigure(encoding='utf-8')

def build_db():
    with open('schema.sql', 'r', encoding='utf-8') as f:
        sql_script = f.read()

    conn = sqlite3.connect('database.sqlite')
    cursor = conn.cursor()
    cursor.executescript(sql_script)
    conn.commit()

    cursor.execute("SELECT name FROM sqlite_master WHERE type='table';")
    tables = [t[0] for t in cursor.fetchall()]
    print("Tables created:", tables)

    cursor.execute("SELECT name_th, gpax, phone FROM profiles;")
    prof = cursor.fetchone()
    print("Profile seed:", prof)

    cursor.execute("SELECT count(*) FROM projects;")
    print("Projects count:", cursor.fetchone()[0])

    cursor.execute("SELECT count(*) FROM certificates;")
    print("Certificates count:", cursor.fetchone()[0])

    conn.close()
    print("database.sqlite built successfully!")

if __name__ == '__main__':
    build_db()
