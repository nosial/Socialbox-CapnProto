@0xe89ac00db4494e9e;

# The page of a listing ordered by something other than arrival.
struct PageQuery {
  page @0 :Int32;
  hasPage @1 :Bool;
  limit @2 :Int32;
  hasLimit @3 :Bool;
}
