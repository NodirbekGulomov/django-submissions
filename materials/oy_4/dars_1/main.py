import psycopg

conn = psycopg.connect(
    "host=localhost port=5432 user=postgres password=admin dbname=postgres")

cur = conn.cursor()

# noinspection SqlDialectInspection
cur.execute("""
                create table if not exists mevalar(
                    id serial primary key,
                    nomi varchar(50),
                    narxi numeric(10,2)
                )
            """)


cur.execute("insert into mevalar(nomi, narxi) values(%s, %s)", ('nok', 22000))
cur.execute("insert into mevalar(nomi, narxi) values(%s, %s)", ('banan', 32000))

# noinspection SqlDialectInspection
mevalar_listi = cur.execute("select * from mevalar").fetchall()
# noinspection SqlDialectInspection
meva = cur.execute("select * from mevalar").fetchone()
# noinspection SqlDialectInspection
mevalar = cur.execute("select * from mevalar").fetchmany(2)

print(mevalar_listi)
print()
print(meva)
print()
print(mevalar)

conn.commit()
