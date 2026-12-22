@0xf684f94e48d24ba5;

using Core = import "/core.capnp";
using Error = Core.Error;
using Enums = import "/enums.capnp";
using Objects = import "/objects.capnp";
using Accounts = import "/objects/accounts.capnp";
using Management = import "/objects/management.capnp";
using Methods = import "/objects/methods.capnp";
using ManagementEnums = import "/enums/management.capnp";

struct ManagementGetServerParameters {
}

struct ManagementGetServerResults {
  result @0 :Management.ManagementServerInfo;
  error @1 :Error;
}

struct ManagementListAccountsParameters {
  query @0 :Text;
  status @1 :Enums.StandingStatus;
  hasStatus @2 :Bool;
  page @3 :Methods.PageQuery;
}

struct ManagementListAccountsResults {
  result @0 :Objects.PageOfManagementAccountInfo;
  error @1 :Error;
}

struct ManagementGetAccountParameters {
  account @0 :Text;
}

struct ManagementGetAccountResults {
  result @0 :Management.ManagementAccountInfo;
  error @1 :Error;
}

struct ManagementListSessionsParameters {
  account @0 :Text;
}

struct ManagementListSessionsResults {
  result @0 :List(Accounts.AccountSession);
  error @1 :Error;
}

struct ManagementCloseSessionsParameters {
  account @0 :Text;
  reason @1 :Text;
}

struct ManagementCloseSessionsResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementSetAccountStatusParameters {
  account @0 :Text;
  status @1 :Enums.StandingStatus;
  hasStatus @2 :Bool;
  reason @3 :Text;
}

struct ManagementSetAccountStatusResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementDeleteAccountParameters {
  account @0 :Text;
  reason @1 :Text;
}

struct ManagementDeleteAccountResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementSetVerifiedParameters {
  account @0 :Text;
  verified @1 :Bool;
  hasVerified @2 :Bool;
  reason @3 :Text;
}

struct ManagementSetVerifiedResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementDeleteInformationFieldParameters {
  account @0 :Text;
  field @1 :Enums.InformationFieldName;
  hasField @2 :Bool;
  reason @3 :Text;
}

struct ManagementDeleteInformationFieldResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementDeletePictureParameters {
  account @0 :Text;
  reason @1 :Text;
}

struct ManagementDeletePictureResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementTransferBotParameters {
  bot @0 :Text;
  owner @1 :Text;
  reason @2 :Text;
}

struct ManagementTransferBotResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementListSpacesParameters {
  type @0 :Text;
  privateSpaces @1 :Bool;
  hasPrivateSpaces @2 :Bool;
  query @3 :Text;
  page @4 :Methods.PageQuery;
}

struct ManagementListSpacesResults {
  result @0 :Objects.PageOfManagementSpaceInfo;
  error @1 :Error;
}

struct ManagementWithholdSpaceParameters {
  space @0 :Text;
  reason @1 :Text;
}

struct ManagementWithholdSpaceResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementWithholdItemParameters {
  space @0 :Text;
  itemUuid @1 :Core.Uuid;
  reason @2 :Text;
}

struct ManagementWithholdItemResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementListReportsParameters {
  page @0 :Methods.PageQuery;
}

struct ManagementListReportsResults {
  result @0 :Objects.PageOfManagementReportInfo;
  error @1 :Error;
}

struct ManagementGetReportsParameters {
  subject @0 :Text;
}

struct ManagementGetReportsResults {
  result @0 :List(Management.ManagementReportEntry);
  error @1 :Error;
}

struct ManagementDeleteReportsParameters {
  subject @0 :Text;
}

struct ManagementDeleteReportsResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementListLogParameters {
  page @0 :Methods.PageQuery;
  actor @1 :Text;
  target @2 :Text;
  method @3 :Text;
}

struct ManagementListLogResults {
  result @0 :Objects.PageOfManagementLogEntry;
  error @1 :Error;
}

struct ManagementBlockParameters {
  subject @0 :Text;
  note @1 :Text;
}

struct ManagementBlockResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementUnblockParameters {
  subject @0 :Text;
}

struct ManagementUnblockResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementListBlocksParameters {
  page @0 :Methods.PageQuery;
}

struct ManagementListBlocksResults {
  result @0 :Objects.PageOfManagementBlockEntry;
  error @1 :Error;
}

struct ManagementPromoteParameters {
  account @0 :Text;
  permissions @1 :List(ManagementEnums.ManagementPermission);
  reason @2 :Text;
}

struct ManagementPromoteResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementDemoteParameters {
  account @0 :Text;
  reason @1 :Text;
}

struct ManagementDemoteResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementListAdministratorsParameters {
}

struct ManagementListAdministratorsResults {
  result @0 :List(Management.ManagementAdministrator);
  error @1 :Error;
}

struct ManagementSetRegistrationParameters {
  registration @0 :Bool;
  hasRegistration @1 :Bool;
  invitations @2 :Text;
}

struct ManagementSetRegistrationResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementListInvitationsParameters {
  page @0 :Methods.PageQuery;
}

struct ManagementListInvitationsResults {
  result @0 :Objects.PageOfManagementInvitationEntry;
  error @1 :Error;
}

struct ManagementDeleteInvitationParameters {
  invitationUuid @0 :Core.Uuid;
}

struct ManagementDeleteInvitationResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementDeleteFactorsParameters {
  account @0 :Text;
  password @1 :Bool;
  hasPassword @2 :Bool;
  otp @3 :Bool;
  hasOtp @4 :Bool;
  reason @5 :Text;
}

struct ManagementDeleteFactorsResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementGetStatusParameters {
}

struct ManagementGetStatusResults {
  result @0 :Management.ManagementStatus;
  error @1 :Error;
}

struct ManagementGetHostKeysParameters {
  domain @0 :Text;
}

struct ManagementGetHostKeysResults {
  result @0 :Management.ManagementHostKeys;
  error @1 :Error;
}

struct ManagementAcceptHostKeysParameters {
  domain @0 :Text;
  keys @1 :List(Text);
}

struct ManagementAcceptHostKeysResults {
  result @0 :Bool;
  error @1 :Error;
}

struct ManagementAnnounceParameters {
  title @0 :Text;
  text @1 :Text;
}

struct ManagementAnnounceResults {
  result @0 :Bool;
  error @1 :Error;
}
