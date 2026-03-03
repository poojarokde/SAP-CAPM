
using { pooja.db.master , pooja.db.transaction } from '../db/datamodel';

service CatalogService @(path: 'CatalogService') {

    entity EmployeeSet as projection on master.employee;
    entity ProductSet as projection on master.product;
    entity BusinessPartnerSet as projection on master.businesspartner;
    entity AddressSet as projection on master.address;
    entity PurchaseOrderSet @(odata.draft.enabled : true, Common.DefaultValuesFunction : 'getDefaultValue') as projection on transaction.purchaseorder
    {
        *,
        case OVERALL_STATUS
        when 'P' then 'Pending'
        when 'A' then 'Approved'
        when 'X' then 'Rejected'
        when 'D' then 'Delivered'
        else 'Unknown'
        end as OverallStatus : String(10),
         case OVERALL_STATUS
        when 'P' then 2
        when 'A' then 3
        when 'X' then 1
        when 'D' then 2
        else 'Unknown'
        end as IconColor : Integer
    }
    actions {
        
        //the system will pass the PO primary key - NODE_KEY automatically to input
        @cds.odata.bindingparameter.name : '_pooja'
        @common.sideEffects :{
            TargetProperties : ['_pooja/GROSS_AMOUNT']
        }
        action boost() returns PurchaseOrderSet
    };
    entity PurchaseItemSet as projection on transaction.poitems;
    
function getLargestOrder() returns array of PurchaseOrderSet;
function getDefaultValue() returns PurchaseOrderSet;

}