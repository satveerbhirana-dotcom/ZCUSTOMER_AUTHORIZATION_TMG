@EndUserText.label: 'TABLE FOR CUSTOMER AUTHORIZATION'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_TableForCustomerAut
  as select from zcustom_auth_tab
  association to parent ZI_TableForCustomerAut_S as _TableForCustomerAll on $projection.SingletonID = _TableForCustomerAll.SingletonID
{
  key tab_code as TabCode,
  key tab_name as TabName,
  key user_id as UserId,
  create1 as Create1,
  change as Change,
  display as Display,
  deletion_user_id as DeletionUserId,
  approver_id_1 as ApproverId1,
  approver_id_2 as ApproverId2,
  @Semantics.user.createdBy: true
  localcreatedby as Localcreatedby,
  @Semantics.systemDateTime.createdAt: true
  localcreatedat as Localcreatedat,
  @Semantics.user.localInstanceLastChangedBy: true
  @Consumption.hidden: true
  locallastchangedby as Locallastchangedby,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  locallastchangedat as Locallastchangedat,
  @Semantics.systemDateTime.lastChangedAt: true
  lastchangedat as Lastchangedat,
  @Consumption.hidden: true
  1 as SingletonID,
  _TableForCustomerAll
  
}
