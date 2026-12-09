@0x8af5fa84f4523791;

enum AccountLogEntryType {
  # The type of an account log entry.
  genesis @0;
  sessionAdd @1;
  sessionRevoke @2;
  generation @3;
  accountKeyRotate @4;
}

enum SessionStatus {
  # Where a session of an account stands.
  active @0;
  revoked @1;
  expired @2;
  notFound @3;
}
