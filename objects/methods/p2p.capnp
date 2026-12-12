@0xdfd8d386e6bc3966;

using Core = import "/core.capnp";
using Error = Core.Error;
using P2p = import "/objects/p2p.capnp";
using Spaces = import "/objects/spaces.capnp";

struct P2pSignalParameters {
  scope @0 :Text;
  envelopes @1 :List(P2p.P2pEnvelope);
  proof @2 :Spaces.SpaceProof;
}

struct P2pSignalResults {
  result @0 :Bool;
  error @1 :Error;
}

struct P2pDeliverSignalsParameters {
  deliveries @0 :List(P2p.P2pDelivery);
}

struct P2pDeliverSignalsResults {
  result @0 :Bool;
  error @1 :Error;
}

struct P2pGetCallParameters {
  scope @0 :Text;
  proof @1 :Spaces.SpaceProof;
}

struct P2pGetCallResults {
  result @0 :P2p.P2pCall;
  error @1 :Error;
}

struct P2pGetIceServersParameters {
}

struct P2pGetIceServersResults {
  result @0 :List(P2p.IceServer);
  error @1 :Error;
}
