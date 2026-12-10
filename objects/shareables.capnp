@0xbbb7a5e92ebc13ee;

using Enums = import "/enums/shareables.capnp";
using Files = import "/objects/files.capnp";
using Cryptography = import "/objects/cryptography.capnp";

# A shared contact.
struct ContactCard {
  address @0 :Text;
  accountKey @1 :Cryptography.TypedKey;
  logSeq @2 :Int64;
  logHash @3 :Data;
  displayName @4 :Text;
}

# How a shared file plays or shows.
struct MediaInfo {
  type @0 :Enums.MediaType;
  hasType @1 :Bool;
  width @2 :Int32;
  hasWidth @3 :Bool;
  height @4 :Int32;
  hasHeight @5 :Bool;
  durationMs @6 :Int64;
  hasDurationMs @7 :Bool;
  preview @8 :Files.FileReference;
  placeholder @9 :Data;
}

# One shared thing.
struct Shareable {
  type @0 :Enums.ShareableType;
  hasType @1 :Bool;
  file @2 :Files.FileReference;
  media @3 :MediaInfo;
  contact @4 :ContactCard;
  link @5 :SharedLink;
}

# A shared hotlink.
struct SharedLink {
  hotlink @0 :Text;
  title @1 :Text;
}
