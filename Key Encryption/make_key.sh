#!/bin/bash

echo '-----BEGIN ENCRYPTED PRIVATE KEY-----'

IV='5F5F6275696C74696E735F5F2E706F77'
key=$(python3 pbkdf2.py $1 $IV)

info='30820535305F06092A864886F70D01050D3052303106092A864886F70D01050C30240410'
info+=$IV  # salt
info+='02020800300C06082A864886F70D02090500301D060960864801650304012A0410'
info+=$IV  # IV
info+='048204D0'

echo '308204BE020100300D06092A864886F70D0101010500048204A8' | xxd -r -p > temp
cat RSA\ PRIVATE\ KEY.txt \
    | head -n -1 | tail -n +2 | base64 -d -i \
    >> temp
data=$(openssl enc -aes256 -e -iv $IV -K $key -in temp \
    | xxd -p | tr -d '\n')
rm temp

echo $info$data | xxd -r -p | base64 -w 64

echo '-----END ENCRYPTED PRIVATE KEY-----'
