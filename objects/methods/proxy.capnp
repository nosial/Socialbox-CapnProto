@0xae6b12678c28de62;

using Core = import "/core.capnp";
using Error = Core.Error;
using Proxy = import "/objects/proxy.capnp";

struct ProxyOpenParameters {
  domain @0 :Text;
  anonymous @1 :Bool;
  hasAnonymous @2 :Bool;
}

struct ProxyOpenResults {
  result @0 :Proxy.ProxyTicket;
  error @1 :Error;
}
