import mysql.connector, os
config = {
    'host':'127.0.0.1',
    'user':os.environ.get('DB_USER','root'),
    'password':os.environ.get('DB_PASS',''),
    'database':os.environ.get('DB_NAME','citcs')
}

try:
    conn = mysql.connector.connect(**config)
    cur = conn.cursor(dictionary=True)
    cur.execute('SELECT id,email,name,role,password,is_active FROM users')
    rows = cur.fetchall()
    print('found', len(rows), 'users')
    for r in rows:
        print(r)
    conn.close()
except Exception as e:
    print('ERROR', e)
