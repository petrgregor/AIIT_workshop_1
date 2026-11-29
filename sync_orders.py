# Legacy nightly order sync script (no docs)
import csv, logging, os, psycopg2

def sync_orders(csv_path, min_amount=100.0):
    conn = psycopg2.connect(os.environ["ERP_DB_URL"])
    imported, skipped = 0, 0
    with open(csv_path, encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter=";"):
            amt = float(r["total_amount"])
            st = r["status"]
            if amt < min_amount or st == "CANCELLED":
                skipped += 1
                continue
            with conn.cursor() as cur:
                cur.execute(
                    "INSERT INTO orders (order_id,"
                    " supplier_id, order_date,"
                    " total_amount, status) "
                    "VALUES (%s, %s, %s, %s, %s) "
                    "ON CONFLICT (order_id) DO NOTHING",
                    (int(r["order_id"]), int(r["supplier_id"]),
                     r["order_date"], amt, st),
                )
            imported += 1
    conn.commit()
    logging.info("Imported=%d Skipped=%d", imported, skipped)
