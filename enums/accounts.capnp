@0x8af5fa84f4523791;

# The type of an account log entry.
enum AccountLogEntryType {
  genesis @0;
  sessionAdd @1;
  sessionRevoke @2;
  generation @3;
  accountKeyRotate @4;
  recoveryKeySet @5;
  move @6;
}

# Where a session of an account stands.
enum SessionStatus {
  active @0;
  revoked @1;
  expired @2;
  notFound @3;
}
