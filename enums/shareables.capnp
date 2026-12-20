@0xb9712885ed29a87a;

# The kind of media a file is.
enum MediaType {
  unknown @0;
  image @1;
  video @2;
  audio @3;
  voice @4;
}

# What a shareable is.
enum ShareableType {
  unknown @0;
  file @1;
  contact @2;
  link @3;
}
