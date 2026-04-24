@EndUserText.label: 'TABLE FOR CUSTOMER AUTHORIZATION Singlet'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@ObjectModel.semanticKey: [ 'SingletonID' ]
@UI: {
  headerInfo: {
    typeName: 'TableForCustomerAll'
  }
}
define root view entity ZI_TableForCustomerAut_S
  as select from I_Language
    left outer join zcustom_auth_tab on 0 = 0
  association [0..*] to I_ABAPTransportRequestText as _ABAPTransportRequestText on $projection.TransportRequestID = _ABAPTransportRequestText.TransportRequestID
  composition [0..*] of ZI_TableForCustomerAut as _TableForCustomerAut
{
  @UI.facet: [ {
    id: 'ZI_TableForCustomerAut', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Table For Customer Authorization', 
    position: 1 , 
    targetElement: '_TableForCustomerAut'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key 1 as SingletonID,
  _TableForCustomerAut,
  @UI.hidden: true
  max( zcustom_auth_tab.lastchangedat ) as LastChangedAtMax,
  @ObjectModel.text.association: '_ABAPTransportRequestText'
  @UI.identification: [ {
    position: 2 , 
    type: #WITH_INTENT_BASED_NAVIGATION, 
    semanticObjectAction: 'manage'
  } ]
  @Consumption.semanticObject: 'CustomizingTransport'
  cast( '' as sxco_transport) as TransportRequestID,
  _ABAPTransportRequestText
  
}
where I_Language.Language = $session.system_language
