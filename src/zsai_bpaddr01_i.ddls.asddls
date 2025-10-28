@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BP Address Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@VDM.viewType: #BASIC
define view entity ZSAI_BPADDR01_I
  as select from zsai_bpaddr01
  composition [0..*] of ZSAI_BPORDER_I as _ZSAIBPORDER
  association to parent ZSAI_BP01_I as _ZSAIBP on $projection.Partnerguid = _ZSAIBP.Bpguid
{
  key addrguid              as Addrguid,
      addrnumber            as Addrnumber,
      partnerguid           as Partnerguid,
      firstname             as Firstname,
      lastname              as Lastname,
      companyname           as Companyname,
      street                as Street,
      postalcode            as Postalcode,
      city                  as City,
      state                 as State,
      country               as Country,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      _ZSAIBP,
      _ZSAIBPORDER
}
