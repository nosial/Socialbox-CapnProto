@0xba926571b91772c5;

# What a challenge asks the user to enter.
enum InputType {
  none @0;
  text @1;
  password @2;
  otp @3;
}

# A step a session still has to take.
enum SessionFlag {
  registrationRequired @0;
  authenticationRequired @1;
  rateLimited @2;
  setPassword @3;
  setOtp @4;
  setDisplayName @5;
  setFirstName @6;
  setMiddleName @7;
  setLastName @8;
  setEmail @9;
  setPhone @10;
  setBirthday @11;
  setUrl @12;
  verPrivacyPolicy @13;
  verTermsOfService @14;
  verCommunityGuidelines @15;
  verEmail @16;
  verSms @17;
  verPhoneCall @18;
  verImageCaptcha @19;
  verTextCaptcha @20;
  verExternalUrl @21;
  verPassword @22;
  verOtp @23;
  verProofOfWork @24;
  logSession @25;
  logImport @26;
  verInvitation @27;
}

# The type of an event of the events stream.
enum EventType {
  unknown @0;
  accountLog @1;
  filesChanged @2;
  inboxSettings @3;
  inboxDelivery @4;
  chatDelivery @5;
  boardChanged @6;
  botsPress @7;
  settingsErase @8;
  profileChanged @9;
  settingsChanged @10;
}

# A profile information field.
enum InformationFieldName {
  displayName @0;
  firstName @1;
  middleName @2;
  lastName @3;
  emailAddress @4;
  phoneNumber @5;
  birthday @6;
  url @7;
  status @8;
  lastSeen @9;
  accentColor @10;
  biography @11;
  location @12;
}

# Who sees an information field.
enum PrivacyState {
  public @0;
  contacts @1;
  private @2;
}

# A flag of a peer.
enum PeerFlag {
  administrator @0;
  moderator @1;
  verified @2;
  bot @3;
}

# The outcome of verifying a content signature.
enum SignatureStatus {
  verified @0;
  invalid @1;
  notFound @2;
  revoked @3;
  expired @4;
  resolutionError @5;
}

# Where an account stands with its server.
enum StandingStatus {
  active @0;
  disabled @1;
  notFound @2;
  sessionExpired @3;
}

# What a host key endorsement says of the key it names.
enum EndorsementRole {
  successor @0;
  former @1;
}

# A document of the server.
enum DocumentType {
  termsOfService @0;
  privacyPolicy @1;
  communityGuidelines @2;
}

# A transport the server serves.
enum TransportType {
  tcp @0;
  websocket @1;
  http @2;
  http3 @3;
}

# What a cleanup request frees.
enum CleanupScope {
  unknown @0;
  inbox @1;
  direct @2;
  sync @3;
  files @4;
}
