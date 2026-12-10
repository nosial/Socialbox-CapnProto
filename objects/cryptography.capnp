@0xfe119c0a8a35a811;

# The algorithm of each cryptographic role a server uses.
struct CryptographyParameters {
  sign @0 :Text;
  kex @1 :Text;
  kdf @2 :Text;
  aead @3 :Text;
  hash @4 :Text;
  mac @5 :Text;
  pbkdf @6 :Text;
}

# A content key sealed to one recipient.
struct SealedKey {
  recipient @0 :Text;
  encapsulation @1 :Data;
  wrappedKey @2 :Data;
}

# A public key with its algorithm. Keys travel as bytes, and their text form (algorithm:base64url) is for hotlinks, DNS and display.
struct TypedKey {
  algorithm @0 :Text;
  raw @1 :Data;
}
