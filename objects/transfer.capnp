@0xbad01bb58a86e15c;

using Enums = import "/enums/files.capnp";

# A ticket for the data plane, which moves file bytes outside RPC.
struct Transfer {
  ticket @0 :Data;
  mode @1 :Enums.TransferMode;
  hasMode @2 :Bool;
  expires @3 :Int64;
}
