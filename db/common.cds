namespace pooja.common;
using { Currency } from '@sap/cds/common';
type Guid: String(32);

type Gender: String(1) enum {
    male = 'M';
    female = 'F';
    undisclosed = 'U';
};

type AmountT : Decimal(10,2) @(
    Semantic.amount.currencyCode: 'CURRENCY_code'
    
);

aspect Amount{
    CURRENCY: Currency;
    GROSS_AMOUNT: AmountT;
    NET_AMOUNT: AmountT;
    TAX_AMOUNT: AmountT;
};

    type PhoneNumber : String(30) @assert.format : '^[6-9]\d{9}$';
    type Email: String(250) @assert.format : '^[a-Za-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';