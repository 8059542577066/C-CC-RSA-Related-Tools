import hashlib
import sys

password = sys.argv[1].encode('utf-8')
salt = bytes.fromhex(sys.argv[2])
aes_256_key = hashlib.pbkdf2_hmac('sha256', password, salt, 2048)

print(aes_256_key.hex()[:64].upper())
