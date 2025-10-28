@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BP Orders Interface View'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define view entity ZSAI_BPORDER_I
  as select from zsai_bporder
  association to parent ZSAI_BPADDR01_I as _ZSAIBPADDR on $projection.Addrguid = _ZSAIBPADDR.Addrguid
  association [1] to ZSAI_BP01_I as _ZSAIBP on $projection.Partnerguid = _ZSAIBP.Bpguid
{
  key orderguid             as Orderguid,
      ordernumber           as Ordernumber,
      addrguid              as Addrguid,
      partnerguid           as Partnerguid,
      partner               as Partner,
      billto                as Billto,
      shipto                as Shipto,
      product               as Product,
      @Semantics.amount.currencyCode : 'Currencycode'
      price                 as Price,
      currencycode          as Currencycode,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at       as LastChangedAt,
      _ZSAIBPADDR, // Make association public
      _ZSAIBP
}
