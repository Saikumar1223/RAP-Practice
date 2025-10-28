@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Business Partner Interface View'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define root view entity ZSAI_BP01_I
  as select from zsai_bp01
  composition[0..*] of ZSAI_BPADDR01_I as _ZSAIBPADDR
{ 
  key bpguid                as Bpguid,
      partner               as Partner,
      firstname             as Firstname,
      lastname              as Lastname,
      companyname           as Companyname,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      _ZSAIBPADDR // Make association public
}
