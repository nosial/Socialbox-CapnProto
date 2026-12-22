@0xb17062c3d7ce508e;

using Core = import "/core.capnp";
using Error = Core.Error;
using BoardEnums = import "/enums/boards.capnp";
using Objects = import "/objects.capnp";
using Methods = import "/objects/methods.capnp";
using Boards = import "/objects/boards.capnp";

struct BoardsAppendParameters {
  board @0 :Text;
  entries @1 :List(Boards.BoardEntry);
  picture @2 :Data;
}

struct BoardsAppendResults {
  result @0 :Boards.BoardInfo;
  error @1 :Error;
}

struct BoardsCreateParameters {
  entry @0 :Boards.BoardEntry;
}

struct BoardsCreateResults {
  result @0 :Boards.BoardInfo;
  error @1 :Error;
}

struct BoardsGetItemsParameters {
  board @0 :Text;
  itemUuids @1 :List(Core.Uuid);
}

struct BoardsGetItemsResults {
  result @0 :List(Boards.BoardItemView);
  error @1 :Error;
}

struct BoardsGetLogParameters {
  board @0 :Text;
  after @1 :Int64;
  hasAfter @2 :Bool;
  limit @3 :Int32;
  hasLimit @4 :Bool;
}

struct BoardsGetLogResults {
  result @0 :List(Boards.BoardEntry);
  error @1 :Error;
}

struct BoardsGetMyVotesParameters {
  board @0 :Text;
  itemUuids @1 :List(Core.Uuid);
}

struct BoardsGetMyVotesResults {
  result @0 :List(Boards.BoardVote);
  error @1 :Error;
}

struct BoardsListChangesParameters {
  cursors @0 :List(Boards.BoardCursor);
  limit @1 :Int32;
  hasLimit @2 :Bool;
}

struct BoardsListChangesResults {
  result @0 :List(Boards.BoardChanges);
  error @1 :Error;
}

struct BoardsListCommentsParameters {
  board @0 :Text;
  postUuid @1 :Core.Uuid;
  after @2 :Int64;
  hasAfter @3 :Bool;
  limit @4 :Int32;
  hasLimit @5 :Bool;
  afterUuid @6 :Core.Uuid;
}

struct BoardsListCommentsResults {
  result @0 :List(Boards.BoardItemView);
  error @1 :Error;
}

struct BoardsListDirectoryParameters {
  query @0 :Text;
  page @1 :Methods.PageQuery;
}

struct BoardsListDirectoryResults {
  result @0 :Objects.PageOfBoardInfo;
  error @1 :Error;
}

struct BoardsListFilesParameters {
  board @0 :Text;
  page @1 :Methods.PageQuery;
}

struct BoardsListFilesResults {
  result @0 :Objects.PageOfBoardItemView;
  error @1 :Error;
}

struct BoardsListPostsParameters {
  board @0 :Text;
  sort @1 :BoardEnums.BoardSort;
  hasSort @2 :Bool;
  page @3 :Methods.PageQuery;
}

struct BoardsListPostsResults {
  result @0 :Objects.PageOfBoardItemView;
  error @1 :Error;
}

struct BoardsResolveParameters {
  board @0 :Text;
}

struct BoardsResolveResults {
  result @0 :Boards.BoardInfo;
  error @1 :Error;
}

struct BoardsSendParameters {
  board @0 :Text;
  item @1 :Boards.BoardItem;
  content @2 :Data;
}

struct BoardsSendResults {
  result @0 :Boards.BoardItemView;
  error @1 :Error;
}

struct BoardsVoteParameters {
  board @0 :Text;
  vote @1 :Boards.BoardVote;
}

struct BoardsVoteResults {
  result @0 :Boards.BoardItemView;
  error @1 :Error;
}