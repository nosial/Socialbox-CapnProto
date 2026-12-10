@0xd10f1ab6058c4f89;

using Stream = import "/capnp/stream.capnp";
using Updates = import "/objects/updates.capnp";
using CoreMethods = import "/objects/methods/core.capnp";
using FilesMethods = import "/objects/methods/files.capnp";
using InboxMethods = import "/objects/methods/inbox.capnp";
using BoardsMethods = import "/objects/methods/boards.capnp";
using ChatsMethods = import "/objects/methods/chats.capnp";
using ProxyMethods = import "/objects/methods/proxy.capnp";
using BotsMethods = import "/objects/methods/bots.capnp";

# The bootstrap capability. Each method hands out a function set the session may use.
interface Session @0xb5a0c0de00000008 {
  core @0 () -> (cap :Core);
  files @1 () -> (cap :Files);
  inbox @2 () -> (cap :Inbox);
  boards @3 () -> (cap :Boards);
  chats @4 () -> (cap :Chats);
  proxy @5 () -> (cap :Proxy);
  bots @6 () -> (cap :Bots);
}

# Exported by a client to receive pushed update pages.

interface UpdateListener @0xb5a0c0de00000009 {
  push @0 Updates.UpdatePush -> Stream.StreamResult;
}

interface Core @0xb5a0c0de00000001 {
  ping @0 CoreMethods.PingParameters -> CoreMethods.PingResults;
  getServerInfo @1 CoreMethods.GetServerInfoParameters -> CoreMethods.GetServerInfoResults;
  getAllowedMethods @2 CoreMethods.GetAllowedMethodsParameters -> CoreMethods.GetAllowedMethodsResults;
  getSelf @3 CoreMethods.GetSelfParameters -> CoreMethods.GetSelfResults;
  getSessionState @4 CoreMethods.GetSessionStateParameters -> CoreMethods.GetSessionStateResults;
  closeSession @5 CoreMethods.CloseSessionParameters -> CoreMethods.CloseSessionResults;
  resolvePeer @6 CoreMethods.ResolvePeerParameters -> CoreMethods.ResolvePeerResults;
  resolvePeers @7 CoreMethods.ResolvePeersParameters -> CoreMethods.ResolvePeersResults;
  getAccountLog @8 CoreMethods.GetAccountLogParameters -> CoreMethods.GetAccountLogResults;
  transparencyGetProof @9 CoreMethods.TransparencyGetProofParameters -> CoreMethods.TransparencyGetProofResults;
  transparencyGetConsistency @10 CoreMethods.TransparencyGetConsistencyParameters -> CoreMethods.TransparencyGetConsistencyResults;
  verifySignature @11 CoreMethods.VerifySignatureParameters -> CoreMethods.VerifySignatureResults;
  getStanding @12 CoreMethods.GetStandingParameters -> CoreMethods.GetStandingResults;
  blocksPut @13 CoreMethods.BlocksPutParameters -> CoreMethods.BlocksPutResults;
  blocksList @14 CoreMethods.BlocksListParameters -> CoreMethods.BlocksListResults;
  grantsRevoke @15 CoreMethods.GrantsRevokeParameters -> CoreMethods.GrantsRevokeResults;
  grantsList @16 CoreMethods.GrantsListParameters -> CoreMethods.GrantsListResults;
  relationshipsCheck @17 CoreMethods.RelationshipsCheckParameters -> CoreMethods.RelationshipsCheckResults;
  getTermsOfService @18 CoreMethods.GetTermsOfServiceParameters -> CoreMethods.GetTermsOfServiceResults;
  getPrivacyPolicy @19 CoreMethods.GetPrivacyPolicyParameters -> CoreMethods.GetPrivacyPolicyResults;
  getCommunityGuidelines @20 CoreMethods.GetCommunityGuidelinesParameters -> CoreMethods.GetCommunityGuidelinesResults;
  acceptTermsOfService @21 CoreMethods.AcceptTermsOfServiceParameters -> CoreMethods.AcceptTermsOfServiceResults;
  acceptPrivacyPolicy @22 CoreMethods.AcceptPrivacyPolicyParameters -> CoreMethods.AcceptPrivacyPolicyResults;
  acceptCommunityGuidelines @23 CoreMethods.AcceptCommunityGuidelinesParameters -> CoreMethods.AcceptCommunityGuidelinesResults;
  settingsAddInformationField @24 CoreMethods.SettingsAddInformationFieldParameters -> CoreMethods.SettingsAddInformationFieldResults;
  settingsUpdateInformationField @25 CoreMethods.SettingsUpdateInformationFieldParameters -> CoreMethods.SettingsUpdateInformationFieldResults;
  settingsUpdateInformationPrivacy @26 CoreMethods.SettingsUpdateInformationPrivacyParameters -> CoreMethods.SettingsUpdateInformationPrivacyResults;
  settingsDeleteInformationField @27 CoreMethods.SettingsDeleteInformationFieldParameters -> CoreMethods.SettingsDeleteInformationFieldResults;
  settingsSetPicture @28 CoreMethods.SettingsSetPictureParameters -> CoreMethods.SettingsSetPictureResults;
  settingsDeletePicture @29 CoreMethods.SettingsDeletePictureParameters -> CoreMethods.SettingsDeletePictureResults;
  settingsGetInformationField @30 CoreMethods.SettingsGetInformationFieldParameters -> CoreMethods.SettingsGetInformationFieldResults;
  settingsListInformationFields @31 CoreMethods.SettingsListInformationFieldsParameters -> CoreMethods.SettingsListInformationFieldsResults;
  settingsInformationFieldExists @32 CoreMethods.SettingsInformationFieldExistsParameters -> CoreMethods.SettingsInformationFieldExistsResults;
  settingsSetPassword @33 CoreMethods.SettingsSetPasswordParameters -> CoreMethods.SettingsSetPasswordResults;
  settingsUpdatePassword @34 CoreMethods.SettingsUpdatePasswordParameters -> CoreMethods.SettingsUpdatePasswordResults;
  settingsDeletePassword @35 CoreMethods.SettingsDeletePasswordParameters -> CoreMethods.SettingsDeletePasswordResults;
  settingsSetOtp @36 CoreMethods.SettingsSetOtpParameters -> CoreMethods.SettingsSetOtpResults;
  settingsDeleteOtp @37 CoreMethods.SettingsDeleteOtpParameters -> CoreMethods.SettingsDeleteOtpResults;
  appendAccountLog @38 CoreMethods.AppendAccountLogParameters -> CoreMethods.AppendAccountLogResults;
  settingsListSessions @39 CoreMethods.SettingsListSessionsParameters -> CoreMethods.SettingsListSessionsResults;
  verificationPasswordAuthentication @40 CoreMethods.VerificationPasswordAuthenticationParameters -> CoreMethods.VerificationPasswordAuthenticationResults;
  verificationOtpAuthentication @41 CoreMethods.VerificationOtpAuthenticationParameters -> CoreMethods.VerificationOtpAuthenticationResults;
  verificationProofOfWork @42 CoreMethods.VerificationProofOfWorkParameters -> CoreMethods.VerificationProofOfWorkResults;
  syncPut @43 CoreMethods.SyncPutParameters -> CoreMethods.SyncPutResults;
  syncGet @44 CoreMethods.SyncGetParameters -> CoreMethods.SyncGetResults;
  syncList @45 CoreMethods.SyncListParameters -> CoreMethods.SyncListResults;
  syncGetKeyBox @46 CoreMethods.SyncGetKeyBoxParameters -> CoreMethods.SyncGetKeyBoxResults;
  notificationsMute @47 CoreMethods.NotificationsMuteParameters -> CoreMethods.NotificationsMuteResults;
  notificationsListMuted @48 CoreMethods.NotificationsListMutedParameters -> CoreMethods.NotificationsListMutedResults;
  spacesCreate @49 CoreMethods.SpacesCreateParameters -> CoreMethods.SpacesCreateResults;
  spacesPutRecords @50 CoreMethods.SpacesPutRecordsParameters -> CoreMethods.SpacesPutRecordsResults;
  spacesGetRecords @51 CoreMethods.SpacesGetRecordsParameters -> CoreMethods.SpacesGetRecordsResults;
  spacesRekey @52 CoreMethods.SpacesRekeyParameters -> CoreMethods.SpacesRekeyResults;
  spacesDeleteRecords @53 CoreMethods.SpacesDeleteRecordsParameters -> CoreMethods.SpacesDeleteRecordsResults;
  spacesSetOwnerKey @54 CoreMethods.SpacesSetOwnerKeyParameters -> CoreMethods.SpacesSetOwnerKeyResults;
  spacesSetPolicy @55 CoreMethods.SpacesSetPolicyParameters -> CoreMethods.SpacesSetPolicyResults;
  spacesGetUsage @56 CoreMethods.SpacesGetUsageParameters -> CoreMethods.SpacesGetUsageResults;
  spacesDelete @57 CoreMethods.SpacesDeleteParameters -> CoreMethods.SpacesDeleteResults;
  getUsage @58 CoreMethods.GetUsageParameters -> CoreMethods.GetUsageResults;
  requestCleanup @59 CoreMethods.RequestCleanupParameters -> CoreMethods.RequestCleanupResults;
  updatesPoll @60 CoreMethods.UpdatesPollParameters -> CoreMethods.UpdatesPollResults;
  updatesSet @61 CoreMethods.UpdatesSetParameters -> CoreMethods.UpdatesSetResults;
  updatesSubscribe @62 CoreMethods.UpdatesSubscribeParameters -> CoreMethods.UpdatesSubscribeResults;
  updatesUnsubscribe @63 CoreMethods.UpdatesUnsubscribeParameters -> CoreMethods.UpdatesUnsubscribeResults;
}

interface Files @0xb5a0c0de00000002 {
  filesCreate @0 FilesMethods.FilesCreateParameters -> FilesMethods.FilesCreateResults;
  filesGetUpload @1 FilesMethods.FilesGetUploadParameters -> FilesMethods.FilesGetUploadResults;
  filesComplete @2 FilesMethods.FilesCompleteParameters -> FilesMethods.FilesCompleteResults;
  filesOpen @3 FilesMethods.FilesOpenParameters -> FilesMethods.FilesOpenResults;
  filesGetInfo @4 FilesMethods.FilesGetInfoParameters -> FilesMethods.FilesGetInfoResults;
  filesDelete @5 FilesMethods.FilesDeleteParameters -> FilesMethods.FilesDeleteResults;
  filesList @6 FilesMethods.FilesListParameters -> FilesMethods.FilesListResults;
  filesGrant @7 FilesMethods.FilesGrantParameters -> FilesMethods.FilesGrantResults;
  filesRevoke @8 FilesMethods.FilesRevokeParameters -> FilesMethods.FilesRevokeResults;
  filesListGrants @9 FilesMethods.FilesListGrantsParameters -> FilesMethods.FilesListGrantsResults;
}

interface Inbox @0xb5a0c0de00000003 {
  inboxSend @0 InboxMethods.InboxSendParameters -> InboxMethods.InboxSendResults;
  inboxDeliver @1 InboxMethods.InboxDeliverParameters -> InboxMethods.InboxDeliverResults;
  inboxList @2 InboxMethods.InboxListParameters -> InboxMethods.InboxListResults;
  inboxGet @3 InboxMethods.InboxGetParameters -> InboxMethods.InboxGetResults;
  inboxDelete @4 InboxMethods.InboxDeleteParameters -> InboxMethods.InboxDeleteResults;
  inboxAck @5 InboxMethods.InboxAckParameters -> InboxMethods.InboxAckResults;
  inboxListDeliveries @6 InboxMethods.InboxListDeliveriesParameters -> InboxMethods.InboxListDeliveriesResults;
  inboxGetSettings @7 InboxMethods.InboxGetSettingsParameters -> InboxMethods.InboxGetSettingsResults;
  inboxSetSettings @8 InboxMethods.InboxSetSettingsParameters -> InboxMethods.InboxSetSettingsResults;
}

interface Boards @0xb5a0c0de00000004 {
  boardsResolve @0 BoardsMethods.BoardsResolveParameters -> BoardsMethods.BoardsResolveResults;
  boardsGetLog @1 BoardsMethods.BoardsGetLogParameters -> BoardsMethods.BoardsGetLogResults;
  boardsListPosts @2 BoardsMethods.BoardsListPostsParameters -> BoardsMethods.BoardsListPostsResults;
  boardsListComments @3 BoardsMethods.BoardsListCommentsParameters -> BoardsMethods.BoardsListCommentsResults;
  boardsGetItems @4 BoardsMethods.BoardsGetItemsParameters -> BoardsMethods.BoardsGetItemsResults;
  boardsGetMyVotes @5 BoardsMethods.BoardsGetMyVotesParameters -> BoardsMethods.BoardsGetMyVotesResults;
  boardsListDirectory @6 BoardsMethods.BoardsListDirectoryParameters -> BoardsMethods.BoardsListDirectoryResults;
  boardsListChanges @7 BoardsMethods.BoardsListChangesParameters -> BoardsMethods.BoardsListChangesResults;
  boardsCreate @8 BoardsMethods.BoardsCreateParameters -> BoardsMethods.BoardsCreateResults;
  boardsAppend @9 BoardsMethods.BoardsAppendParameters -> BoardsMethods.BoardsAppendResults;
  boardsSend @10 BoardsMethods.BoardsSendParameters -> BoardsMethods.BoardsSendResults;
  boardsVote @11 BoardsMethods.BoardsVoteParameters -> BoardsMethods.BoardsVoteResults;
  boardsListFiles @12 BoardsMethods.BoardsListFilesParameters -> BoardsMethods.BoardsListFilesResults;
}

interface Chats @0xb5a0c0de00000005 {
  chatsCreate @0 ChatsMethods.ChatsCreateParameters -> ChatsMethods.ChatsCreateResults;
  chatsAppend @1 ChatsMethods.ChatsAppendParameters -> ChatsMethods.ChatsAppendResults;
  chatsJoin @2 ChatsMethods.ChatsJoinParameters -> ChatsMethods.ChatsJoinResults;
  chatsRequestJoin @3 ChatsMethods.ChatsRequestJoinParameters -> ChatsMethods.ChatsRequestJoinResults;
  chatsListRequests @4 ChatsMethods.ChatsListRequestsParameters -> ChatsMethods.ChatsListRequestsResults;
  chatsDeleteRequest @5 ChatsMethods.ChatsDeleteRequestParameters -> ChatsMethods.ChatsDeleteRequestResults;
  chatsLeave @6 ChatsMethods.ChatsLeaveParameters -> ChatsMethods.ChatsLeaveResults;
  chatsSend @7 ChatsMethods.ChatsSendParameters -> ChatsMethods.ChatsSendResults;
  chatsListHistory @8 ChatsMethods.ChatsListHistoryParameters -> ChatsMethods.ChatsListHistoryResults;
  chatsGetMessages @9 ChatsMethods.ChatsGetMessagesParameters -> ChatsMethods.ChatsGetMessagesResults;
  chatsListChanges @10 ChatsMethods.ChatsListChangesParameters -> ChatsMethods.ChatsListChangesResults;
  chatsListRosterHistory @11 ChatsMethods.ChatsListRosterHistoryParameters -> ChatsMethods.ChatsListRosterHistoryResults;
  chatsResolve @12 ChatsMethods.ChatsResolveParameters -> ChatsMethods.ChatsResolveResults;
  chatsGetLog @13 ChatsMethods.ChatsGetLogParameters -> ChatsMethods.ChatsGetLogResults;
  chatsListDirectory @14 ChatsMethods.ChatsListDirectoryParameters -> ChatsMethods.ChatsListDirectoryResults;
  chatsListMembers @15 ChatsMethods.ChatsListMembersParameters -> ChatsMethods.ChatsListMembersResults;
  chatsListFiles @16 ChatsMethods.ChatsListFilesParameters -> ChatsMethods.ChatsListFilesResults;
  chatsSignal @17 ChatsMethods.ChatsSignalParameters -> ChatsMethods.ChatsSignalResults;
  chatsOpenDirect @18 ChatsMethods.ChatsOpenDirectParameters -> ChatsMethods.ChatsOpenDirectResults;
  chatsCloseDirect @19 ChatsMethods.ChatsCloseDirectParameters -> ChatsMethods.ChatsCloseDirectResults;
  chatsListDirect @20 ChatsMethods.ChatsListDirectParameters -> ChatsMethods.ChatsListDirectResults;
  chatsSendDirect @21 ChatsMethods.ChatsSendDirectParameters -> ChatsMethods.ChatsSendDirectResults;
  chatsDeliver @22 ChatsMethods.ChatsDeliverParameters -> ChatsMethods.ChatsDeliverResults;
  chatsDeliverSignal @23 ChatsMethods.ChatsDeliverSignalParameters -> ChatsMethods.ChatsDeliverSignalResults;
  chatsAdmitDirect @24 ChatsMethods.ChatsAdmitDirectParameters -> ChatsMethods.ChatsAdmitDirectResults;
  chatsAck @25 ChatsMethods.ChatsAckParameters -> ChatsMethods.ChatsAckResults;
}

interface Proxy @0xb5a0c0de00000006 {
  proxyOpen @0 ProxyMethods.ProxyOpenParameters -> ProxyMethods.ProxyOpenResults;
}

interface Bots @0xb5a0c0de00000007 {
  botsCreate @0 BotsMethods.BotsCreateParameters -> BotsMethods.BotsCreateResults;
  botsList @1 BotsMethods.BotsListParameters -> BotsMethods.BotsListResults;
  botsGet @2 BotsMethods.BotsGetParameters -> BotsMethods.BotsGetResults;
  botsUpdate @3 BotsMethods.BotsUpdateParameters -> BotsMethods.BotsUpdateResults;
  botsSetCommands @4 BotsMethods.BotsSetCommandsParameters -> BotsMethods.BotsSetCommandsResults;
  botsIssueKey @5 BotsMethods.BotsIssueKeyParameters -> BotsMethods.BotsIssueKeyResults;
  botsRevokeKey @6 BotsMethods.BotsRevokeKeyParameters -> BotsMethods.BotsRevokeKeyResults;
  botsDelete @7 BotsMethods.BotsDeleteParameters -> BotsMethods.BotsDeleteResults;
}
