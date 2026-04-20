import hashlib
candidates = ['Admin@123','citcsinfo2026@gmail.com','Admin@1234','password','admin','Admin@123!']
for pw in candidates:
    print(pw, hashlib.sha256(pw.encode()).hexdigest())
