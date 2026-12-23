@0xd968c41e13d712f1;

# A ticket the home server issues for tunneling to another server.
struct ProxyTicket {
  ticket @0 :Data;
  domain @1 :Text;
  expires @2 :Int64;
  keys @3 :List(Data);
}
