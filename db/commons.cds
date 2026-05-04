namespace mycapapp.commons;
// using domain specific values
type Gender : String(1) enum{
    male ='M';
    female ='F';
    undisclosed ='U';
};
// when we put amount in sap  we always use a reference field  -currencyCode
// when we put quantit in sap we always provide a  -UoM
// @ - annotation

// type AmountT : Decimal(10,2) @(
//     Semantics.amount.currencyCode : 'CURRENCY_code',
//     sap.unit:'CURRENCY_code'
// );
// type Currency : String(3);
type Currency : String(3);

type AmountT : Decimal(10,2) @(
    Semantics.amount.currencyCode : 'CURRENCY',
    sap.unit:'CURRENCY'
);

 
 aspect Amount : {
    CURRENCY : Currency;
    GROSS_AMOUNT : AmountT;
    TAX_AMOUNT : AmountT;
    NET_AMOUNT : AmountT;

 }

// reusable types : wich can we refer in all tables
// like a data elment in ABAP

type Guid : UUID;

//regular expression is used for pattern matching
// 
type Email : String(255) @assert.format: '^[\\w.-]+@[\\w.-]+\\.[A-Za-z]{2,}$';
type PhoneNumber : String(20)
    @assert.format: '^\\+?[1-9]\\d{1,14}$';