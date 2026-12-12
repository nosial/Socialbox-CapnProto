@0xd434061f98c60216;

# The type of a signal between the devices of a call.
enum P2pSignalType {
  unknown @0;
  ring @1;
  accept @2;
  decline @3;
  busy @4;
  cancel @5;
  join @6;
  heartbeat @7;
  leave @8;
  hangup @9;
  media @10;
  settings @11;
  control @12;
  offer @13;
  answer @14;
  renegotiate @15;
  candidate @16;
  key @17;
  forward @18;
}

# What a server sees of a signal's type.
enum P2pEnvelopeType {
  unknown @0;
  ring @1;
  join @2;
  heartbeat @3;
  leave @4;
  settings @5;
  control @6;
  signal @7;
}

# A kind of media or channel a device sends.
enum P2pMediaType {
  unknown @0;
  audio @1;
  video @2;
  screen @3;
  data @4;
}

# Who may send a kind of media in a group call.
enum P2pPolicy {
  unknown @0;
  everyone @1;
  admins @2;
  off @3;
}

# What a moderator does to a group call's participant.
enum P2pControlType {
  unknown @0;
  mute @1;
  unmute @2;
  volume @3;
  remove @4;
}

# A step of asking for a forwarded stream.
enum P2pForwardType {
  unknown @0;
  subscribe @1;
  accept @2;
  full @3;
  cancel @4;
}

# How a direct call ended.
enum P2pCallOutcome {
  unknown @0;
  answered @1;
  missed @2;
  declined @3;
  cancelled @4;
  failed @5;
}
