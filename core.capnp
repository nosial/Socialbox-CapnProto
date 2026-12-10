@0xc70812267436fcbf;

using Rpc = import "/capnp/rpc.capnp";

# A UUID as its two 64-bit halves.
struct Uuid {
  hi @0 :UInt64;
  lo @1 :UInt64;
}

# A plain value of open shape: what a JSON value can hold, plus bytes.
struct Value {
  union {
    null @0 :Void;
    bool @1 :Bool;
    int @2 :Int64;
    float @3 :Float64;
    text @4 :Text;
    data @5 :Data;
    list @6 :List(Value);
    map @7 :List(Field);
  }

  # One entry of a map.
  struct Field {
    key @0 :Text;
    value @1 :Value;
  }
}

# A Socialbox error. A method that fails returns it in the `error` field of its results, beside an unset `result`.
struct Error {
  code @0 :Int32;
  message @1 :Text;
  data @2 :Value;
}

# The RPC messages one sealed envelope carries, in order.
struct Messages {
  list @0 :List(Rpc.Message);
}

# The results of a call that returns one capability.
struct CapResult {
  cap @0 :AnyPointer;
}

# Parameters or results with no fields.
struct Empty {
}