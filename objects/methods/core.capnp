@0xe431ffaec7081e6a;

using Core = import "/core.capnp";
using Error = Core.Error;
using Enums = import "/enums.capnp";
using Objects = import "/objects.capnp";
using Accounts = import "/objects/accounts.capnp";
using Contacts = import "/objects/contacts.capnp";
using Server = import "/objects/server.capnp";
using Spaces = import "/objects/spaces.capnp";
using Sync = import "/objects/sync.capnp";
using Protocol = import "/objects/protocol.capnp";
using Transparency = import "/objects/transparency.capnp";
using Updates = import "/objects/updates.capnp";
using Cryptography = import "/objects/cryptography.capnp";

struct DocumentsAcceptCommunityGuidelinesParameters {
}

struct DocumentsAcceptCommunityGuidelinesResults {
  result @0 :Bool;
  error @1 :Error;
}

struct DocumentsAcceptPrivacyPolicyParameters {
}

struct DocumentsAcceptPrivacyPolicyResults {
  result @0 :Bool;
  error @1 :Error;
}

struct DocumentsAcceptTermsOfServiceParameters {
}

struct DocumentsAcceptTermsOfServiceResults {
  result @0 :Bool;
  error @1 :Error;
}

struct AccountsAppendLogParameters {
  entries @0 :List(Accounts.AccountLogEntry);
  boxes @1 :List(Sync.KeyBox);
  link @2 :Sync.RootLink;
  peer @3 :Text;
  receipts @4 :List(Transparency.TransparencyProof);
}

struct AccountsAppendLogResults {
  result @0 :Accounts.AccountLogHead;
  error @1 :Error;
}

struct AccountsImportLogParameters {
  entries @0 :List(Accounts.AccountLogEntry);
  boxes @1 :List(Sync.KeyBox);
  link @2 :Sync.RootLink;
  receipts @3 :List(Transparency.TransparencyProof);
}

struct AccountsImportLogResults {
  result @0 :Accounts.AccountLogHead;
  error @1 :Error;
}

struct BlocksListParameters {
  after @0 :Int64;
  hasAfter @1 :Bool;
  limit @2 :Int32;
  hasLimit @3 :Bool;
}

struct BlocksListResults {
  result @0 :Contacts.RelationshipPage;
  error @1 :Error;
}

struct BlocksPutParameters {
  entry @0 :Contacts.RelationshipEntry;
}

struct BlocksPutResults {
  result @0 :Contacts.RelationshipHead;
  error @1 :Error;
}

struct SessionsCloseParameters {
}

struct SessionsCloseResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SessionsRefillParameters {
  solution @0 :Int64;
}

struct SessionsRefillResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SessionsSetPushParameters {
  endpoint @0 :Text;
}

struct SessionsSetPushResults {
  result @0 :Bool;
  error @1 :Error;
}

struct AccountsGetLogParameters {
  peer @0 :Text;
  after @1 :Int64;
  hasAfter @2 :Bool;
  pass @3 :Contacts.ReachPass;
  known @4 :Accounts.AccountLogHead;
  sessionKey @5 :Cryptography.TypedKey;
}

struct AccountsGetLogResults {
  result @0 :Accounts.AccountLogPage;
  error @1 :Error;
}

struct SessionsListMethodsParameters {
}

struct SessionsListMethodsResults {
  result @0 :List(ResultEntry);
  error @1 :Error;

  struct ResultEntry {
    # The methods of one function set the session may call.

    key @0 :Text;
    value @1 :List(Text);
  }
}

struct DocumentsGetCommunityGuidelinesParameters {
}

struct DocumentsGetCommunityGuidelinesResults {
  result @0 :Server.ServerDocument;
  error @1 :Error;
}

struct DocumentsGetPrivacyPolicyParameters {
}

struct DocumentsGetPrivacyPolicyResults {
  result @0 :Server.ServerDocument;
  error @1 :Error;
}

struct AccountsGetSelfParameters {
}

struct AccountsGetSelfResults {
  result @0 :Objects.Peer;
  error @1 :Error;
}

struct ServerGetInfoParameters {
}

struct ServerGetInfoResults {
  result @0 :Server.ServerInfo;
  error @1 :Error;
}

struct SessionsGetStateParameters {
}

struct SessionsGetStateResults {
  result @0 :Objects.SessionInfo;
  error @1 :Error;
}

struct AccountsGetStandingParameters {
  peer @0 :Text;
  sessionKey @1 :Cryptography.TypedKey;
  pass @2 :Contacts.ReachPass;
  known @3 :Accounts.AccountLogHead;
  visit @4 :Protocol.Visit;
}

struct AccountsGetStandingResults {
  result @0 :Objects.Standing;
  error @1 :Error;
}

struct DocumentsGetTermsOfServiceParameters {
}

struct DocumentsGetTermsOfServiceResults {
  result @0 :Server.ServerDocument;
  error @1 :Error;
}

struct AccountsGetUsageParameters {
}

struct AccountsGetUsageResults {
  result @0 :List(Objects.UsageEntry);
  error @1 :Error;
}

struct GrantsListParameters {
  after @0 :Int64;
  hasAfter @1 :Bool;
  limit @2 :Int32;
  hasLimit @3 :Bool;
}

struct GrantsListResults {
  result @0 :Contacts.RelationshipPage;
  error @1 :Error;
}

struct GrantsRevokeParameters {
  entry @0 :Contacts.RelationshipEntry;
}

struct GrantsRevokeResults {
  result @0 :Contacts.RelationshipHead;
  error @1 :Error;
}

struct RelationshipsImportParameters {
  entries @0 :List(Contacts.RelationshipEntry);
  salt @1 :Data;
}

struct RelationshipsImportResults {
  result @0 :Bool;
  error @1 :Error;
}

struct NotificationsListMutedParameters {
  threadUuids @0 :List(Core.Uuid);
}

struct NotificationsListMutedResults {
  result @0 :List(Core.Uuid);
  error @1 :Error;
}

struct NotificationsMuteParameters {
  threadUuids @0 :List(Core.Uuid);
  muted @1 :Bool;
}

struct NotificationsMuteResults {
  result @0 :Bool;
  error @1 :Error;
}

struct PingParameters {
}

struct PingResults {
  result @0 :Bool;
  error @1 :Error;
}

struct RelationshipsCheckParameters {
  grant @0 :Contacts.TrustGrant;
}

struct RelationshipsCheckResults {
  result @0 :Contacts.GrantCheck;
  error @1 :Error;
}

struct AccountsRequestCleanupParameters {
  scopes @0 :List(Enums.CleanupScope);
}

struct AccountsRequestCleanupResults {
  result @0 :Objects.CleanupResult;
  error @1 :Error;
}

struct PeersResolveParameters {
  peer @0 :Text;
  pass @1 :Contacts.ReachPass;
}

struct PeersResolveResults {
  result @0 :Objects.Peer;
  error @1 :Error;
}

struct PeersResolveManyParameters {
  peers @0 :List(Text);
  passes @1 :List(Contacts.ReachPass);
}

struct PeersResolveManyResults {
  result @0 :List(Objects.Peer);
  error @1 :Error;
}

struct SettingsAddInformationFieldParameters {
  field @0 :Enums.InformationFieldName;
  hasField @1 :Bool;
  value @2 :Text;
  privacy @3 :Enums.PrivacyState;
  hasPrivacy @4 :Bool;
}

struct SettingsAddInformationFieldResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsDeleteInformationFieldParameters {
  field @0 :Enums.InformationFieldName;
  hasField @1 :Bool;
}

struct SettingsDeleteInformationFieldResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsDeleteOtpParameters {
  code @0 :Text;
  password @1 :Data;
  authorization @2 :Accounts.FactorAuthorization;
}

struct SettingsDeleteOtpResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsDeletePasswordParameters {
  password @0 :Data;
  authorization @1 :Accounts.FactorAuthorization;
}

struct SettingsDeletePasswordResults {
  result @0 :Bool;
  error @1 :Error;
}

struct PicturesGetParameters {
  pictureUuid @0 :Core.Uuid;
}

struct PicturesGetResults {
  result @0 :Data;
  error @1 :Error;
}

struct SettingsDeletePictureParameters {
}

struct SettingsDeletePictureResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsGetInformationFieldParameters {
  field @0 :Enums.InformationFieldName;
  hasField @1 :Bool;
}

struct SettingsGetInformationFieldResults {
  result @0 :Objects.InformationField;
  error @1 :Error;
}

struct SettingsCheckInformationFieldParameters {
  field @0 :Enums.InformationFieldName;
  hasField @1 :Bool;
}

struct SettingsCheckInformationFieldResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsListInformationFieldsParameters {
}

struct SettingsListInformationFieldsResults {
  result @0 :List(Objects.InformationField);
  error @1 :Error;
}

struct SettingsListSessionsParameters {
}

struct SettingsListSessionsResults {
  result @0 :List(Accounts.AccountSession);
  error @1 :Error;
}

struct SettingsSetOtpParameters {
  password @0 :Data;
  authorization @1 :Accounts.FactorAuthorization;
}

struct SettingsSetOtpResults {
  result @0 :Text;
  error @1 :Error;
}

struct SettingsSetPasswordParameters {
  password @0 :Cryptography.TypedKey;
  authorization @1 :Accounts.FactorAuthorization;
}

struct SettingsSetPasswordResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsSetPictureParameters {
  image @0 :Data;
}

struct SettingsSetPictureResults {
  result @0 :Objects.Picture;
  error @1 :Error;
}

struct SettingsUpdateInformationFieldParameters {
  field @0 :Enums.InformationFieldName;
  hasField @1 :Bool;
  value @2 :Text;
}

struct SettingsUpdateInformationFieldResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsUpdateInformationPrivacyParameters {
  field @0 :Enums.InformationFieldName;
  hasField @1 :Bool;
  privacy @2 :Enums.PrivacyState;
  hasPrivacy @3 :Bool;
}

struct SettingsUpdateInformationPrivacyResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsUpdatePasswordParameters {
  password @0 :Cryptography.TypedKey;
  existingPassword @1 :Data;
  authorization @2 :Accounts.FactorAuthorization;
}

struct SettingsUpdatePasswordResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SpacesCreateParameters {
  space @0 :Text;
  nonce @1 :Data;
  accessKey @2 :Cryptography.TypedKey;
  adminKey @3 :Cryptography.TypedKey;
  ownerKey @4 :Cryptography.TypedKey;
  proof @5 :Spaces.SpaceProof;
}

struct SpacesCreateResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SpacesDeleteParameters {
  space @0 :Text;
  proof @1 :Spaces.SpaceProof;
}

struct SpacesDeleteResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SpacesDeleteRecordsParameters {
  space @0 :Text;
  recordUuids @1 :List(Core.Uuid);
  proof @2 :Spaces.SpaceProof;
}

struct SpacesDeleteRecordsResults {
  result @0 :Int32;
  error @1 :Error;
}

struct SpacesGetRecordsParameters {
  space @0 :Text;
  after @1 :Int64;
  hasAfter @2 :Bool;
  limit @3 :Int32;
  hasLimit @4 :Bool;
  proof @5 :Spaces.SpaceProof;
}

struct SpacesGetRecordsResults {
  result @0 :Objects.CursorPageOfSealedRecord;
  error @1 :Error;
}

struct SpacesGetUsageParameters {
  space @0 :Text;
  proof @1 :Spaces.SpaceProof;
}

struct SpacesGetUsageResults {
  result @0 :Objects.UsageEntry;
  error @1 :Error;
}

struct SpacesPutRecordsParameters {
  space @0 :Text;
  records @1 :List(Spaces.SealedRecord);
  proof @2 :Spaces.SpaceProof;
}

struct SpacesPutRecordsResults {
  result @0 :List(Spaces.SealedRecord);
  error @1 :Error;
}

struct SpacesPutKeysParameters {
  space @0 :Text;
  keysUuid @1 :Core.Uuid;
  epoch @2 :Int64;
  base @3 :Int64;
  slots @4 :List(Spaces.SpaceKeySlot);
  proof @5 :Spaces.SpaceProof;
}

struct SpacesPutKeysResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SpacesGetKeysParameters {
  space @0 :Text;
  epoch @1 :Int64;
  tags @2 :List(Data);
  proof @3 :Spaces.SpaceProof;
}

struct SpacesGetKeysResults {
  result @0 :Spaces.SpaceKeys;
  error @1 :Error;
}

struct SpacesRekeyParameters {
  space @0 :Text;
  epoch @1 :Int64;
  accessKey @2 :Cryptography.TypedKey;
  adminKey @3 :Cryptography.TypedKey;
  keysUuid @4 :Core.Uuid;
  seen @5 :Int64;
  records @6 :List(Spaces.SealedRecord);
  proof @7 :Spaces.SpaceProof;
}

struct SpacesRekeyResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SpacesSetOwnerKeyParameters {
  space @0 :Text;
  ownerKey @1 :Cryptography.TypedKey;
  proof @2 :Spaces.SpaceProof;
}

struct SpacesSetOwnerKeyResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SpacesSetPolicyParameters {
  space @0 :Text;
  cleanup @1 :Int64;
  pictureUuid @2 :Core.Uuid;
  picture @3 :Data;
  proof @4 :Spaces.SpaceProof;
}

struct SpacesSetPolicyResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SyncGetKeyBoxParameters {
  account @0 :Bool;
  hasAccount @1 :Bool;
}

struct SyncGetKeyBoxResults {
  result @0 :Sync.KeyBox;
  error @1 :Error;
}

struct SyncGetParameters {
  recordIds @0 :List(Data);
}

struct SyncGetResults {
  result @0 :List(Sync.SyncRecord);
  error @1 :Error;
}

struct SyncListParameters {
  after @0 :Int64;
  hasAfter @1 :Bool;
  limit @2 :Int32;
  hasLimit @3 :Bool;
}

struct SyncListResults {
  result @0 :Objects.CursorPageOfSyncRecord;
  error @1 :Error;
}

struct SyncPutParameters {
  writes @0 :List(Sync.SyncWrite);
}

struct SyncPutResults {
  result @0 :List(Sync.SyncChange);
  error @1 :Error;
}

struct TransparencyGetConsistencyParameters {
  from @0 :Int64;
  hasFrom @1 :Bool;
  to @2 :Int64;
  hasTo @3 :Bool;
}

struct TransparencyGetConsistencyResults {
  result @0 :List(Data);
  error @1 :Error;
}

struct TransparencyGetHeadParameters {
  domain @0 :Text;
}

struct TransparencyGetHeadResults {
  result @0 :Transparency.TransparencyHead;
  error @1 :Error;
}

struct TransparencyGetProofParameters {
  peer @0 :Text;
  knownSize @1 :Int64;
  hasKnownSize @2 :Bool;
  pass @3 :Contacts.ReachPass;
  known @4 :Accounts.AccountLogHead;
}

struct TransparencyGetProofResults {
  result @0 :Transparency.TransparencyProof;
  error @1 :Error;
}

struct UpdatesPollParameters {
  streams @0 :List(Updates.UpdateCursor);
  types @1 :List(Text);
  limit @2 :Int32;
  hasLimit @3 :Bool;
}

struct UpdatesPollResults {
  result @0 :Updates.UpdateBatch;
  error @1 :Error;
}

struct UpdatesSetParameters {
  streams @0 :List(Text);
  types @1 :List(Text);
}

struct UpdatesSetResults {
  result @0 :Updates.UpdateSelection;
  error @1 :Error;
}

struct UpdatesSubscribeParameters {
  listener @0 :AnyPointer;
  streams @1 :List(Updates.UpdateCursor);
  types @2 :List(Text);
}

struct UpdatesSubscribeResults {
  result @0 :Updates.UpdateBatch;
  error @1 :Error;
}

struct UpdatesUnsubscribeParameters {
  streams @0 :List(Text);
}

struct UpdatesUnsubscribeResults {
  result @0 :Bool;
  error @1 :Error;
}

struct VerificationAuthenticateOtpParameters {
  code @0 :Text;
}

struct VerificationAuthenticateOtpResults {
  result @0 :Bool;
  error @1 :Error;
}

struct VerificationAuthenticatePasswordParameters {
  password @0 :Data;
}

struct VerificationAuthenticatePasswordResults {
  result @0 :Bool;
  error @1 :Error;
}

struct VerificationSolveProofOfWorkParameters {
  solution @0 :Int64;
}

struct VerificationSolveProofOfWorkResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SignaturesVerifyParameters {
  peer @0 :Text;
  sessionKey @1 :Cryptography.TypedKey;
  signature @2 :Data;
  sha256 @3 :Data;
  time @4 :Int64;
  hasTime @5 :Bool;
}

struct SignaturesVerifyResults {
  result @0 :Objects.SignatureVerification;
  error @1 :Error;
}
struct SettingsGetReachParameters {
}

struct SettingsGetReachResults {
  result @0 :Contacts.ReachSettings;
  error @1 :Error;
}

struct SettingsSetReachParameters {
  key @0 :Data;
  discoverable @1 :Bool;
  hasDiscoverable @2 :Bool;
}

struct SettingsSetReachResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsEraseAccountParameters {
  authorization @0 :Accounts.FactorAuthorization;
  password @1 :Data;
  code @2 :Text;
}

struct SettingsEraseAccountResults {
  result @0 :Int64;
  error @1 :Error;
}

struct SettingsCancelEraseParameters {
}

struct SettingsCancelEraseResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SettingsGetEraseParameters {
}

struct SettingsGetEraseResults {
  result @0 :Int64;
  error @1 :Error;
}

struct VerificationAnswerInvitationParameters {
  code @0 :Text;
}

struct VerificationAnswerInvitationResults {
  result @0 :Bool;
  error @1 :Error;
}

struct InvitationsCreateParameters {
  maxUses @0 :Int64;
  hasMaxUses @1 :Bool;
  expires @2 :Int64;
  hasExpires @3 :Bool;
}

struct InvitationsCreateResults {
  result @0 :Accounts.InvitationCreated;
  error @1 :Error;
}

struct InvitationsListParameters {
}

struct InvitationsListResults {
  result @0 :List(Accounts.Invitation);
  error @1 :Error;
}

struct InvitationsDeleteParameters {
  invitationUuid @0 :Core.Uuid;
}

struct InvitationsDeleteResults {
  result @0 :Bool;
  error @1 :Error;
}

struct VerificationAnswerChallengeParameters {
  flag @0 :Enums.SessionFlag;
  answer @1 :Text;
  hasFlag @2 :Bool;
}

struct VerificationAnswerChallengeResults {
  result @0 :Bool;
  error @1 :Error;
}

struct SpacesGetStandingsParameters {
  space @0 :Text;
  signers @1 :List(Cryptography.TypedKey);
}

struct SpacesGetStandingsResults {
  result @0 :List(Objects.Standing);
  error @1 :Error;
}

struct InvitationsGetAllowanceParameters {
}

struct InvitationsGetAllowanceResults {
  result @0 :Accounts.InvitationAllowance;
  error @1 :Error;
}

struct ProvisioningPutParameters {
  mailbox @0 :Core.Uuid;
  value @1 :Data;
}

struct ProvisioningPutResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ProvisioningGetParameters {
  mailbox @0 :Core.Uuid;
}

struct ProvisioningGetResults {
  result @0 :Data;
  error @1 :Error;
}
