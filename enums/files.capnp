@0xfb619304857cdc71;

# Where a file stands.
enum FileStatus {
  unknown @0;
  uploading @1;
  complete @2;
  deleted @3;
}

# What a data plane transfer does.
enum TransferMode {
  unknown @0;
  download @1;
  upload @2;
}
