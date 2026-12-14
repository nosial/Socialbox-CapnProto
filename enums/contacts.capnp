@0xf551bfa412f63e59;

# Where a trust grant stands.
enum GrantStatus {
  valid @0;
  revoked @1;
  expired @2;
  invalid @3;
}

# The type of a relationship list entry.
enum RelationshipEntryType {
  block @0;
  unblock @1;
  revoke @2;
}

# Who a reach pass was made for: one contact, or anyone the account shared a contact link with.
enum ReachPassType {
  contact @0;
  link @1;
}
