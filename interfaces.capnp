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
using ReportsMethods = import "/objects/methods/reports.capnp";
using ManagementMethods = import "/objects/methods/management.capnp";
using P2pMethods = import "/objects/methods/p2p.capnp";

# The bootstrap capability. Each method hands out a function set the session may use.
interface Session @0xb5a0c0de00000100 {
  core @0 () -> (cap :Core);
  files @1 () -> (cap :Files);
  inbox @2 () -> (cap :Inbox);
  boards @3 () -> (cap :Boards);
  chats @4 () -> (cap :Chats);
  proxy @5 () -> (cap :Proxy);
  bots @6 () -> (cap :Bots);
  reports @7 () -> (cap :Reports);
  management @8 () -> (cap :Management);
  p2p @9 () -> (cap :P2p);
}

# Exported by a client to receive pushed update pages.

interface UpdateListener @0xb5a0c0de00000101 {
  push @0 Updates.UpdatePush -> Stream.StreamResult;
}

interface Core @0xb5a0c0de00000001 {
  ping @0 CoreMethods.PingParameters -> CoreMethods.PingResults;
  serverGetInfo @1 CoreMethods.ServerGetInfoParameters -> CoreMethods.ServerGetInfoResults;
  sessionsListMethods @2 CoreMethods.SessionsListMethodsParameters -> CoreMethods.SessionsListMethodsResults;
  accountsGetSelf @3 CoreMethods.AccountsGetSelfParameters -> CoreMethods.AccountsGetSelfResults;
  sessionsGetState @4 CoreMethods.SessionsGetStateParameters -> CoreMethods.SessionsGetStateResults;
  sessionsClose @5 CoreMethods.SessionsCloseParameters -> CoreMethods.SessionsCloseResults;
  peersResolve @6 CoreMethods.PeersResolveParameters -> CoreMethods.PeersResolveResults;
  peersResolveMany @7 CoreMethods.PeersResolveManyParameters -> CoreMethods.PeersResolveManyResults;
  accountsGetLog @8 CoreMethods.AccountsGetLogParameters -> CoreMethods.AccountsGetLogResults;
  transparencyGetProof @9 CoreMethods.TransparencyGetProofParameters -> CoreMethods.TransparencyGetProofResults;
  transparencyGetConsistency @10 CoreMethods.TransparencyGetConsistencyParameters -> CoreMethods.TransparencyGetConsistencyResults;
  signaturesVerify @11 CoreMethods.SignaturesVerifyParameters -> CoreMethods.SignaturesVerifyResults;
  accountsGetStanding @12 CoreMethods.AccountsGetStandingParameters -> CoreMethods.AccountsGetStandingResults;
  blocksPut @13 CoreMethods.BlocksPutParameters -> CoreMethods.BlocksPutResults;
  blocksList @14 CoreMethods.BlocksListParameters -> CoreMethods.BlocksListResults;
  grantsRevoke @15 CoreMethods.GrantsRevokeParameters -> CoreMethods.GrantsRevokeResults;
  grantsList @16 CoreMethods.GrantsListParameters -> CoreMethods.GrantsListResults;
  relationshipsCheck @17 CoreMethods.RelationshipsCheckParameters -> CoreMethods.RelationshipsCheckResults;
  documentsGetTermsOfService @18 CoreMethods.DocumentsGetTermsOfServiceParameters -> CoreMethods.DocumentsGetTermsOfServiceResults;
  documentsGetPrivacyPolicy @19 CoreMethods.DocumentsGetPrivacyPolicyParameters -> CoreMethods.DocumentsGetPrivacyPolicyResults;
  documentsGetCommunityGuidelines @20 CoreMethods.DocumentsGetCommunityGuidelinesParameters -> CoreMethods.DocumentsGetCommunityGuidelinesResults;
  documentsAcceptTermsOfService @21 CoreMethods.DocumentsAcceptTermsOfServiceParameters -> CoreMethods.DocumentsAcceptTermsOfServiceResults;
  documentsAcceptPrivacyPolicy @22 CoreMethods.DocumentsAcceptPrivacyPolicyParameters -> CoreMethods.DocumentsAcceptPrivacyPolicyResults;
  documentsAcceptCommunityGuidelines @23 CoreMethods.DocumentsAcceptCommunityGuidelinesParameters -> CoreMethods.DocumentsAcceptCommunityGuidelinesResults;
  settingsAddInformationField @24 CoreMethods.SettingsAddInformationFieldParameters -> CoreMethods.SettingsAddInformationFieldResults;
  settingsUpdateInformationField @25 CoreMethods.SettingsUpdateInformationFieldParameters -> CoreMethods.SettingsUpdateInformationFieldResults;
  settingsUpdateInformationPrivacy @26 CoreMethods.SettingsUpdateInformationPrivacyParameters -> CoreMethods.SettingsUpdateInformationPrivacyResults;
  settingsDeleteInformationField @27 CoreMethods.SettingsDeleteInformationFieldParameters -> CoreMethods.SettingsDeleteInformationFieldResults;
  settingsSetPicture @28 CoreMethods.SettingsSetPictureParameters -> CoreMethods.SettingsSetPictureResults;
  settingsDeletePicture @29 CoreMethods.SettingsDeletePictureParameters -> CoreMethods.SettingsDeletePictureResults;
  settingsGetInformationField @30 CoreMethods.SettingsGetInformationFieldParameters -> CoreMethods.SettingsGetInformationFieldResults;
  settingsListInformationFields @31 CoreMethods.SettingsListInformationFieldsParameters -> CoreMethods.SettingsListInformationFieldsResults;
  settingsCheckInformationField @32 CoreMethods.SettingsCheckInformationFieldParameters -> CoreMethods.SettingsCheckInformationFieldResults;
  settingsSetPassword @33 CoreMethods.SettingsSetPasswordParameters -> CoreMethods.SettingsSetPasswordResults;
  settingsUpdatePassword @34 CoreMethods.SettingsUpdatePasswordParameters -> CoreMethods.SettingsUpdatePasswordResults;
  settingsDeletePassword @35 CoreMethods.SettingsDeletePasswordParameters -> CoreMethods.SettingsDeletePasswordResults;
  settingsSetOtp @36 CoreMethods.SettingsSetOtpParameters -> CoreMethods.SettingsSetOtpResults;
  settingsDeleteOtp @37 CoreMethods.SettingsDeleteOtpParameters -> CoreMethods.SettingsDeleteOtpResults;
  accountsAppendLog @38 CoreMethods.AccountsAppendLogParameters -> CoreMethods.AccountsAppendLogResults;
  settingsListSessions @39 CoreMethods.SettingsListSessionsParameters -> CoreMethods.SettingsListSessionsResults;
  verificationAuthenticatePassword @40 CoreMethods.VerificationAuthenticatePasswordParameters -> CoreMethods.VerificationAuthenticatePasswordResults;
  verificationAuthenticateOtp @41 CoreMethods.VerificationAuthenticateOtpParameters -> CoreMethods.VerificationAuthenticateOtpResults;
  verificationSolveProofOfWork @42 CoreMethods.VerificationSolveProofOfWorkParameters -> CoreMethods.VerificationSolveProofOfWorkResults;
  syncPut @43 CoreMethods.SyncPutParameters -> CoreMethods.SyncPutResults;
  syncGet @44 CoreMethods.SyncGetParameters -> CoreMethods.SyncGetResults;
  syncList @45 CoreMethods.SyncListParameters -> CoreMethods.SyncListResults;
  syncGetKeyBox @46 CoreMethods.SyncGetKeyBoxParameters -> CoreMethods.SyncGetKeyBoxResults;
  notificationsMute @47 CoreMethods.NotificationsMuteParameters -> CoreMethods.NotificationsMuteResults;
  notificationsListMuted @48 CoreMethods.NotificationsListMutedParameters -> CoreMethods.NotificationsListMutedResults;
  spacesCreate @49 CoreMethods.SpacesCreateParameters -> CoreMethods.SpacesCreateResults;
  spacesPutRecords @50 CoreMethods.SpacesPutRecordsParameters -> CoreMethods.SpacesPutRecordsResults;
  spacesGetRecords @51 CoreMethods.SpacesGetRecordsParameters -> CoreMethods.SpacesGetRecordsResults;
  spacesPutKeys @52 CoreMethods.SpacesPutKeysParameters -> CoreMethods.SpacesPutKeysResults;
  spacesGetKeys @53 CoreMethods.SpacesGetKeysParameters -> CoreMethods.SpacesGetKeysResults;
  spacesRekey @54 CoreMethods.SpacesRekeyParameters -> CoreMethods.SpacesRekeyResults;
  spacesDeleteRecords @55 CoreMethods.SpacesDeleteRecordsParameters -> CoreMethods.SpacesDeleteRecordsResults;
  spacesSetOwnerKey @56 CoreMethods.SpacesSetOwnerKeyParameters -> CoreMethods.SpacesSetOwnerKeyResults;
  spacesSetPolicy @57 CoreMethods.SpacesSetPolicyParameters -> CoreMethods.SpacesSetPolicyResults;
  spacesGetUsage @58 CoreMethods.SpacesGetUsageParameters -> CoreMethods.SpacesGetUsageResults;
  spacesDelete @59 CoreMethods.SpacesDeleteParameters -> CoreMethods.SpacesDeleteResults;
  accountsGetUsage @60 CoreMethods.AccountsGetUsageParameters -> CoreMethods.AccountsGetUsageResults;
  accountsRequestCleanup @61 CoreMethods.AccountsRequestCleanupParameters -> CoreMethods.AccountsRequestCleanupResults;
  updatesPoll @62 CoreMethods.UpdatesPollParameters -> CoreMethods.UpdatesPollResults;
  updatesSet @63 CoreMethods.UpdatesSetParameters -> CoreMethods.UpdatesSetResults;
  updatesSubscribe @64 CoreMethods.UpdatesSubscribeParameters -> CoreMethods.UpdatesSubscribeResults;
  updatesUnsubscribe @65 CoreMethods.UpdatesUnsubscribeParameters -> CoreMethods.UpdatesUnsubscribeResults;
  sessionsRefill @66 CoreMethods.SessionsRefillParameters -> CoreMethods.SessionsRefillResults;
  sessionsSetPush @67 CoreMethods.SessionsSetPushParameters -> CoreMethods.SessionsSetPushResults;
  accountsImportLog @68 CoreMethods.AccountsImportLogParameters -> CoreMethods.AccountsImportLogResults;
  settingsGetReach @69 CoreMethods.SettingsGetReachParameters -> CoreMethods.SettingsGetReachResults;
  settingsSetReach @70 CoreMethods.SettingsSetReachParameters -> CoreMethods.SettingsSetReachResults;
  picturesGet @71 CoreMethods.PicturesGetParameters -> CoreMethods.PicturesGetResults;
  settingsEraseAccount @72 CoreMethods.SettingsEraseAccountParameters -> CoreMethods.SettingsEraseAccountResults;
  settingsCancelErase @73 CoreMethods.SettingsCancelEraseParameters -> CoreMethods.SettingsCancelEraseResults;
  settingsGetErase @74 CoreMethods.SettingsGetEraseParameters -> CoreMethods.SettingsGetEraseResults;
  verificationAnswerInvitation @75 CoreMethods.VerificationAnswerInvitationParameters -> CoreMethods.VerificationAnswerInvitationResults;
  invitationsCreate @76 CoreMethods.InvitationsCreateParameters -> CoreMethods.InvitationsCreateResults;
  invitationsList @77 CoreMethods.InvitationsListParameters -> CoreMethods.InvitationsListResults;
  invitationsDelete @78 CoreMethods.InvitationsDeleteParameters -> CoreMethods.InvitationsDeleteResults;
  verificationAnswerChallenge @79 CoreMethods.VerificationAnswerChallengeParameters -> CoreMethods.VerificationAnswerChallengeResults;
  spacesGetStandings @80 CoreMethods.SpacesGetStandingsParameters -> CoreMethods.SpacesGetStandingsResults;
  transparencyGetHead @81 CoreMethods.TransparencyGetHeadParameters -> CoreMethods.TransparencyGetHeadResults;
  relationshipsImport @82 CoreMethods.RelationshipsImportParameters -> CoreMethods.RelationshipsImportResults;
  invitationsGetAllowance @83 CoreMethods.InvitationsGetAllowanceParameters -> CoreMethods.InvitationsGetAllowanceResults;
  provisioningPut @84 CoreMethods.ProvisioningPutParameters -> CoreMethods.ProvisioningPutResults;
  provisioningGet @85 CoreMethods.ProvisioningGetParameters -> CoreMethods.ProvisioningGetResults;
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
  filesRehost @10 FilesMethods.FilesRehostParameters -> FilesMethods.FilesRehostResults;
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
  inboxRequest @9 InboxMethods.InboxRequestParameters -> InboxMethods.InboxRequestResults;
  inboxDismissAlerts @10 InboxMethods.InboxDismissAlertsParameters -> InboxMethods.InboxDismissAlertsResults;
  inboxSendAlert @11 InboxMethods.InboxSendAlertParameters -> InboxMethods.InboxSendAlertResults;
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
  chatsResolve @11 ChatsMethods.ChatsResolveParameters -> ChatsMethods.ChatsResolveResults;
  chatsGetLog @12 ChatsMethods.ChatsGetLogParameters -> ChatsMethods.ChatsGetLogResults;
  chatsListDirectory @13 ChatsMethods.ChatsListDirectoryParameters -> ChatsMethods.ChatsListDirectoryResults;
  chatsListMembers @14 ChatsMethods.ChatsListMembersParameters -> ChatsMethods.ChatsListMembersResults;
  chatsListFiles @15 ChatsMethods.ChatsListFilesParameters -> ChatsMethods.ChatsListFilesResults;
  chatsSignal @16 ChatsMethods.ChatsSignalParameters -> ChatsMethods.ChatsSignalResults;
  chatsOpenDirect @17 ChatsMethods.ChatsOpenDirectParameters -> ChatsMethods.ChatsOpenDirectResults;
  chatsCloseDirect @18 ChatsMethods.ChatsCloseDirectParameters -> ChatsMethods.ChatsCloseDirectResults;
  chatsListDirect @19 ChatsMethods.ChatsListDirectParameters -> ChatsMethods.ChatsListDirectResults;
  chatsSendDirect @20 ChatsMethods.ChatsSendDirectParameters -> ChatsMethods.ChatsSendDirectResults;
  chatsDeliver @21 ChatsMethods.ChatsDeliverParameters -> ChatsMethods.ChatsDeliverResults;
  chatsDeliverSignal @22 ChatsMethods.ChatsDeliverSignalParameters -> ChatsMethods.ChatsDeliverSignalResults;
  chatsAdmitDirect @23 ChatsMethods.ChatsAdmitDirectParameters -> ChatsMethods.ChatsAdmitDirectResults;
  chatsAck @24 ChatsMethods.ChatsAckParameters -> ChatsMethods.ChatsAckResults;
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
  botsPress @8 BotsMethods.BotsPressParameters -> BotsMethods.BotsPressResults;
  botsSetRequirements @9 BotsMethods.BotsSetRequirementsParameters -> BotsMethods.BotsSetRequirementsResults;
  botsPutPicture @10 BotsMethods.BotsPutPictureParameters -> BotsMethods.BotsPutPictureResults;
}

interface Reports @0xb5a0c0de00000008 {
  reportsCreate @0 ReportsMethods.ReportsCreateParameters -> ReportsMethods.ReportsCreateResults;
}

interface Management @0xb5a0c0de00000009 {
  managementGetServer @0 ManagementMethods.ManagementGetServerParameters -> ManagementMethods.ManagementGetServerResults;
  managementListAccounts @1 ManagementMethods.ManagementListAccountsParameters -> ManagementMethods.ManagementListAccountsResults;
  managementGetAccount @2 ManagementMethods.ManagementGetAccountParameters -> ManagementMethods.ManagementGetAccountResults;
  managementListSessions @3 ManagementMethods.ManagementListSessionsParameters -> ManagementMethods.ManagementListSessionsResults;
  managementCloseSessions @4 ManagementMethods.ManagementCloseSessionsParameters -> ManagementMethods.ManagementCloseSessionsResults;
  managementSetAccountStatus @5 ManagementMethods.ManagementSetAccountStatusParameters -> ManagementMethods.ManagementSetAccountStatusResults;
  managementDeleteAccount @6 ManagementMethods.ManagementDeleteAccountParameters -> ManagementMethods.ManagementDeleteAccountResults;
  managementSetVerified @7 ManagementMethods.ManagementSetVerifiedParameters -> ManagementMethods.ManagementSetVerifiedResults;
  managementDeleteInformationField @8 ManagementMethods.ManagementDeleteInformationFieldParameters -> ManagementMethods.ManagementDeleteInformationFieldResults;
  managementDeletePicture @9 ManagementMethods.ManagementDeletePictureParameters -> ManagementMethods.ManagementDeletePictureResults;
  managementTransferBot @10 ManagementMethods.ManagementTransferBotParameters -> ManagementMethods.ManagementTransferBotResults;
  managementListSpaces @11 ManagementMethods.ManagementListSpacesParameters -> ManagementMethods.ManagementListSpacesResults;
  managementWithholdSpace @12 ManagementMethods.ManagementWithholdSpaceParameters -> ManagementMethods.ManagementWithholdSpaceResults;
  managementWithholdItem @13 ManagementMethods.ManagementWithholdItemParameters -> ManagementMethods.ManagementWithholdItemResults;
  managementListReports @14 ManagementMethods.ManagementListReportsParameters -> ManagementMethods.ManagementListReportsResults;
  managementGetReports @15 ManagementMethods.ManagementGetReportsParameters -> ManagementMethods.ManagementGetReportsResults;
  managementDeleteReports @16 ManagementMethods.ManagementDeleteReportsParameters -> ManagementMethods.ManagementDeleteReportsResults;
  managementListLog @17 ManagementMethods.ManagementListLogParameters -> ManagementMethods.ManagementListLogResults;
  managementBlock @18 ManagementMethods.ManagementBlockParameters -> ManagementMethods.ManagementBlockResults;
  managementUnblock @19 ManagementMethods.ManagementUnblockParameters -> ManagementMethods.ManagementUnblockResults;
  managementListBlocks @20 ManagementMethods.ManagementListBlocksParameters -> ManagementMethods.ManagementListBlocksResults;
  managementPromote @21 ManagementMethods.ManagementPromoteParameters -> ManagementMethods.ManagementPromoteResults;
  managementDemote @22 ManagementMethods.ManagementDemoteParameters -> ManagementMethods.ManagementDemoteResults;
  managementListAdministrators @23 ManagementMethods.ManagementListAdministratorsParameters -> ManagementMethods.ManagementListAdministratorsResults;
  managementSetRegistration @24 ManagementMethods.ManagementSetRegistrationParameters -> ManagementMethods.ManagementSetRegistrationResults;
  managementListInvitations @25 ManagementMethods.ManagementListInvitationsParameters -> ManagementMethods.ManagementListInvitationsResults;
  managementDeleteInvitation @26 ManagementMethods.ManagementDeleteInvitationParameters -> ManagementMethods.ManagementDeleteInvitationResults;
  managementDeleteFactors @27 ManagementMethods.ManagementDeleteFactorsParameters -> ManagementMethods.ManagementDeleteFactorsResults;
  managementGetStatus @28 ManagementMethods.ManagementGetStatusParameters -> ManagementMethods.ManagementGetStatusResults;
  managementGetHostKeys @29 ManagementMethods.ManagementGetHostKeysParameters -> ManagementMethods.ManagementGetHostKeysResults;
  managementAcceptHostKeys @30 ManagementMethods.ManagementAcceptHostKeysParameters -> ManagementMethods.ManagementAcceptHostKeysResults;
  managementAnnounce @31 ManagementMethods.ManagementAnnounceParameters -> ManagementMethods.ManagementAnnounceResults;
}

interface P2p @0xb5a0c0de0000000a {
  p2pSignal @0 P2pMethods.P2pSignalParameters -> P2pMethods.P2pSignalResults;
  p2pDeliverSignals @1 P2pMethods.P2pDeliverSignalsParameters -> P2pMethods.P2pDeliverSignalsResults;
  p2pGetCall @2 P2pMethods.P2pGetCallParameters -> P2pMethods.P2pGetCallResults;
  p2pGetIceServers @3 P2pMethods.P2pGetIceServersParameters -> P2pMethods.P2pGetIceServersResults;
}
