import psycopg


def get_connection():
    return psycopg.connect("host=localhost port=5432 dbname=postgres user=postgres password=admin")


def init():
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute(
                "CREATE TABLE IF NOT EXISTS kitoblar(id SERIAL PRIMARY KEY, nomi VARCHAR(50 ) NOT NULL, muallif VARCHAR(50) NOT NULL);"
            )
    print("Jadval qo'shildi")


def kitob_qoshish(kitob_nomi, kitob_muallif):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("INSERT INTO kitoblar(nomi, muallif) VALUES(%s, %s)", (kitob_nomi, kitob_muallif))


def kitoblarni_korish():
    with get_connection() as conn:
        with conn.cursor() as cur:
            return cur.execute("SELECT * FROM kitoblar").fetchall()


def kitobni_qidirish(kitob_nomi):
    with get_connection() as conn:
        with conn.cursor() as cur:
            return cur.execute("SELECT * FROM kitoblar WHERE nomi = %s", (kitob_nomi,)).fetchall()


def malumotni_tahrirlash(kitob_id, kitob_nomi, kitob_muallif):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("UPDATE kitoblar SET nomi = %s, muallif = %s WHERE id = %s", (kitob_nomi, kitob_muallif, kitob_id))


def yozuvni_ochirish(kitob_id):
    with get_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("DELETE FROM kitoblar WHERE id = %s", (kitob_id,))


def menyu():
    while True:
        amal = input(
            "0.Dasturdan chiqish\n1.Yangi kitob qo‘shish\n2.Barcha kitoblarni ko‘rish\n3.Nomi bo‘yicha qidirish\n4.Ma’lumotni tahrirlash\n5.Yozuvni o‘chirish: ")
        if amal == '0':
            print("Dasturdan chiqildi!")
            break
        elif amal == '1':
            try:
                kitob_nomi = input("Kitob nomini kiriting: ")
                kitob_muallif = input("Kitob muallifni kiriting: ")
                kitob_qoshish(kitob_nomi, kitob_muallif)
                get_connection().commit()
                print("Kitob qo'shildi\n")
            except Exception:
                get_connection().rollback()
                print("Error\n")
        elif amal == '2':
            try:
                for kitob in kitoblarni_korish():
                    print(kitob)
            except Exception:
                print("Error\n")
        elif amal == '3':
            try:
                kitob_nomi = input("Kitob nomini kiriting: ")
                for kitob in kitobni_qidirish(kitob_nomi):
                    print(kitob)
            except Exception:
                print("Error\n")
        elif amal == '4':
            try:
                kitob_id = input("Kitob 'id'ni kiriting: ")
                kitob_nomi = input("Kitob nomini kiriting: ")
                kitob_muallif = input("Kitob muallifni kiriting: ")
                malumotni_tahrirlash(kitob_id, kitob_nomi, kitob_muallif)
                get_connection().commit()
                print("Malumotni tahrirlandi\n")
            except Exception:
                print("Error")
                get_connection().rollback()
        elif amal == '5':
            try:
                kitob_id = input("Kitob 'id'ni kiriting: ")
                yozuvni_ochirish(kitob_id)
                get_connection().commit()
                print("Yozuvni ochirildi\n")
            except Exception:
                print("Error\n")
                get_connection().rollback()
        else:
            print("Bunday amal yo'q!")


def main():
    init()
    menyu()


main()
