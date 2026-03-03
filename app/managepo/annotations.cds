using CatalogService as service from '../../srv/CatalogService';

annotate service.PurchaseOrderSet with @(
    UI.SelectionFields: [
        PO_ID,
        PARTNER_GUID.COMPANY_NAME,
        PARTNER_GUID.ADDRESS_GUID.COUNTRY,
        GROSS_AMOUNT,
        OVERALL_STATUS
    ],

UI.LineItem: [
    {
          $Type : 'UI.DataField',
           Value : PO_ID,
    },
    {
          $Type : 'UI.DataField',
           Value : NOTE,
    },
    {
      $Type : 'UI.DataField',
           Value : PARTNER_GUID.COMPANY_NAME,
    },
    {
        $Type : 'UI.DataField',
        Value : PARTNER_GUID.ADDRESS_GUID.COUNTRY,
    },
    {
        $Type : 'UI.DataField',
        Value : GROSS_AMOUNT,
    },
    {
        $Type : 'UI.DataFieldForAction',
        Action : 'CatalogService.boost',
        Label : 'Boost',
        Inline : true
    },
  {
      $Type : 'UI.DataField',
      Value : OVERALL_STATUS,
      Criticality: IconColor
  },

],

UI.HeaderInfo:{
    TypeName: 'Purchase Order',
    TypeNamePlural: 'Purchase Orders',
    Title: { Value: PO_ID },
    Description : { Value:PARTNER_GUID.COMPANY_NAME },
    ImageUrl:'https://cdn.mos.cms.futurecdn.net/MWK8SDoTyK8MKRCPHnrmvB-1000-80.jpg.webp'
},
UI.Facets:[
    {
        $Type : 'UI.CollectionFacet',
        Label : 'General Information',
        Facets : [
            {
                Label : 'Basic Information',
                $Type : 'UI.ReferenceFacet',
                Target : '@UI.Identification',
            },
            {
                Label : 'Pricing Details',
                $Type : 'UI.ReferenceFacet',
                Target : '@UI.FieldGroup#spiderman',
            },
            {
            Label : 'Additional data',
            $Type : 'UI.ReferenceFacet',
            Target : '@UI.FieldGroup#superman'
            },
        ],

    },
    {
        $Type : 'UI.ReferenceFacet',
        Label : 'Items',
        Target : ITEMS.@UI.LineItem,
    },
],
UI.Identification:
[
    {
        $Type : 'UI.DataField',
        Value : PO_ID,
    },
   {
       $Type : 'UI.DataField',
       Value : PARTNER_GUID_NODE_KEY,
   },
   {
       $Type : 'UI.DataField',
       Value : NOTE,
   },
],

UI.FieldGroup #spiderman:{
   
   Data : [
    {
       $Type : 'UI.DataField',
       Value : GROSS_AMOUNT
    },
    {
        $Type : 'UI.DataField',
        Value : NET_AMOUNT
    },
    {
        $Type : 'UI.DataField',
        Value : TAX_AMOUNT
    }
   ]
},

UI.FieldGroup #superman : {
    
    Data : [
        {
            $Type : 'UI.DataField',
            Value : CURRENCY_code
        },
        {
            $Type : 'UI.DataField',
            Value : OVERALL_STATUS
        },
        {
            $Type : 'UI.DataField',
            Value : LIFECYCLE_STATUS
        }
     ]
}
);

annotate service.PurchaseItemSet with @(

    UI.HeaderInfo : {
        TypeName :'PO Item',
        TypeNamePlural : 'Purchase Order Item',
        Title : { Value : PO_ITEM_POS },
        Description : { Value : PRODUCT_GUID.DESCRIPTION}
    },
  UI.LineItem : [
    {
        $Type : 'UI.DataField',
        Value : PO_ITEM_POS
    },
    {
        $Type : 'UI.DataField',
        Value : PRODUCT_GUID_NODE_KEY
    },
    {
        $Type : 'UI.DataField',
        Value : GROSS_AMOUNT
    },
    {
        $Type : 'UI.DataField',
         Value : NET_AMOUNT   
     },
     {
        $Type : 'UI.DataField',
        Value : TAX_AMOUNT
     }
  ],
  UI.Facets: [
       {
           $Type : 'UI.ReferenceFacet',
           Label : 'Item details',
           Target : '@UI.Identification',
       },
  ],
  UI.Identification :[
    {
        $Type : 'UI.DataField',
        Value : PO_ITEM_POS
    },
    {
        $Type : 'UI.DataField',
        Value : PRODUCT_GUID_NODE_KEY
    },
    {
        $Type : 'UI.DataField',
        Value : GROSS_AMOUNT
    },
   {
       $Type : 'UI.DataField',
       Value : NET_AMOUNT,
   },
   {
       $Type : 'UI.DataField',
       Value : TAX_AMOUNT,
   },
   {
       $Type : 'UI.DataField',
       Value : CURRENCY_code,
   },
  ],
);

annotate service.PurchaseOrderSet with {
    @Common.Text: OverallStatus
    OVERALL_STATUS;
    @Common.Text : NOTE
     PO_ID;
   @Common.Text : PARTNER_GUID.COMPANY_NAME
   @valueList.entity : service.BusinessPartnerSet
  // @Common : { TextArrangement : #TextOnly,}
   PARTNER_GUID;
} ;

annotate service.PurchaseItemSet with {
   @Common.Text : PRODUCT_GUID.DESCRIPTION
  // @Common : { TextArrangement : #TextOnly,}
  @valueList.entity : service.ProductSet
   PRODUCT_GUID;
} ;
@cds.odata.valuelist
annotate service.BusinessPartnerSet with @(
UI.Identification:[
    {
        $Type : 'UI.DataField',
        Value : COMPANY_NAME,
    },
  
]

);

@cds.odata.valuelist 
annotate service.ProductSet with @(
    UI.Identification:[
      {
          $Type : 'UI.DataField',
          Value : DESCRIPTION,
      },   
    ]
);




