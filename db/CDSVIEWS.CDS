namespace pooja.cds;

using { pooja.db.master, pooja.db.transaction } from './datamodel';


context CDSViews {
    define view![POWorkList] as 
    select from transaction.purchaseorder{}
    key PO_ID as![PurchaseOrderId],
    key Items.PO_ITEM_POS as![ItemPosition],
    PARTNER_GUID.BP_ID as![PartnerId],
    PARTNER_GUID.COMPANY_NAME as![CompanyName],
    NET_AMOUNT as![NetAmount],
    TAX_AMOUNT as![TaxAmount],
    CURRENCY as![CurrencyCode],
    OVERALL_S666TATUS as![OverallStatus],
    Items.PRODUCT_GUID.PRODUCT_ID as![ProductId],
    Items.PRODUCT_GUID.DESCRIPTION as![Description],
    PARTNER_GUID.ADDRESS_GUID.CITY as![City],
    PARTNER_GUID.ADDRESS_GUID.COUNTRY as![Country]
    }