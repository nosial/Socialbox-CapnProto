@0xccf300e12c58cb99;

using Core = import "/core.capnp";
using Enums = import "/enums/p2p.capnp";
using Cryptography = import "/objects/cryptography.capnp";

# A signal of a device's session to the devices of a call, signed by the session.
struct P2pSignal {
  scope @0 :Text;
  callUuid @1 :Core.Uuid;
  type @2 :Enums.P2pSignalType;
  from @3 :Text;
  to @4 :Text;
  toKey @5 :Cryptography.TypedKey;
  seq @6 :Int64;
  time @7 :Int64;
  payload @8 :P2pPayload;
  signer @9 :Cryptography.TypedKey;
  signature @10 :Data;
}

# What a signal carries; each type uses its own members.
struct P2pPayload {
  media @0 :List(Enums.P2pMediaType);
  callKey @1 :Cryptography.TypedKey;
  sessionUuid @2 :Core.Uuid;
  sdp @3 :Text;
  candidates @4 :List(Text);
  settings @5 :P2pCallSettings;
  control @6 :P2pControl;
  capacity @7 :P2pCapacity;
  state @8 :P2pMediaState;
  sframeKey @9 :P2pSframeKey;
  forward @10 :P2pForward;
  reason @11 :Text;
}

# A group call's settings.
struct P2pCallSettings {
  title @0 :Text;
  video @1 :Enums.P2pPolicy;
  screen @2 :Enums.P2pPolicy;
  speak @3 :Enums.P2pPolicy;
}

# A moderator's action on a group call's participant.
struct P2pControl {
  type @0 :Enums.P2pControlType;
  target @1 :Text;
  targetKey @2 :Cryptography.TypedKey;
  volume @3 :Int32;
}

# What a device of a group call sends and forwards.
struct P2pCapacity {
  send @0 :Bool;
  directSlots @1 :Int32;
  forwardSlots @2 :Int32;
}

# A device's own microphone, camera and screen.
struct P2pMediaState {
  audio @0 :Bool;
  video @1 :Bool;
  screen @2 :Bool;
}

# A sender's SFrame key.
struct P2pSframeKey {
  keyId @0 :Int64;
  key @1 :Data;
}

# A step of asking for a forwarded stream.
struct P2pForward {
  type @0 :Enums.P2pForwardType;
  senderKey @1 :Cryptography.TypedKey;
  forwarders @2 :List(Cryptography.TypedKey);
}

# A signal as servers carry it.
struct P2pEnvelope {
  scope @0 :Text;
  callUuid @1 :Core.Uuid;
  type @2 :Enums.P2pEnvelopeType;
  sender @3 :Text;
  route @4 :Core.Uuid;
  toKey @5 :Cryptography.TypedKey;
  epoch @6 :Int64;
  seal @7 :Cryptography.SealedKey;
  sealed @8 :Data;
  signal @9 :P2pSignal;
  position @10 :Int64;
  time @11 :Int64;
}

# A direct chat's envelope handed from the sender's server to the recipient's.
struct P2pDelivery {
  sender @0 :Text;
  recipient @1 :Text;
  chatUuid @2 :Core.Uuid;
  envelope @3 :P2pEnvelope;
}

# A scope's current group call.
struct P2pCall {
  scope @0 :Text;
  callUuid @1 :Core.Uuid;
  started @2 :Int64;
  settings @3 :P2pEnvelope;
  participants @4 :List(P2pEnvelope);
  controls @5 :List(P2pEnvelope);
}

# A STUN or TURN server and its credentials.
struct IceServer {
  urls @0 :List(Text);
  username @1 :Text;
  credential @2 :Text;
  expires @3 :Int64;
}
