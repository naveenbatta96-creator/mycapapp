// namespace mycapapp.myviews;
 

// using {mycapapp.db.master , mycapapp.db.transaction  } from './data-model';


// context CDSViews {
//     define view ![POWorklist] as 
//     select from transaction.purchaseorder    {
//         key PO_ID as ![PurchseOrderId],
//         key Items.PO_ITEM_POS as ![ItemPosition],
//         PARTNER_GUID.BP_ID as ![PartnerGuid],
//         Items.GROSS_AMOUNT as ![GrossAmount],
//         Items.NET_AMOUNT as![NetAmount],
//         Items.TAX_AMOUNT as ![TaxAmount],
//         Items.CURRENCY as ![CurrencyCode],
//         OVERALL_STATUS as ![Status],
//         Items.PRODUCT_GUID.CATEGORY  as ![Category],
//         Items.PRODUCT_GUID.DESCRIPTION as ![ProductName],
//         PARTNER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
//         PARTNER_GUID.ADDRESS_GUID.CITY as ![City]
//     };

//     define view ![ProductHelpView] as select from master.product
//     {
//         PRODUCT_ID as ![ProductId],
//         DESCRIPTION as ![ProductName],
//         CATEGORY as ![Category],
//         PRICE as ![Price],
//         CURRENCY_code as ![CurrencyCode],
//         SUPPLIER_GUID.COMPANY_NAME as ![SupplierName]
//     };

//     define view ![ItemView] as 
//     select from transaction.poitems {
//         PARENT_KEY.PARTNER_GUID.NODE_KEY as ![SupplierId],
//         PRODUCT_GUID.NODE_KEY as ![ProductKey],
//         GROSS_AMOUNT as ![GrossAmount],
//         NET_AMOUNT as ![NetAmount],
//         TAX_AMOUNT as ![TaxAmount],
//         CURRENCY as ![CurrencyCode],
//         PARENT_KEY.OVERALL_STATUS as ![Status]
//     };
// // view with lazy loding
//     define view ![ProductView] as  select from master.product
//     //  mixin is key word to define loose coupling of dependent data
//     // wich tells framework to never load the dependent data untill requested
//     mixin{
//         // $projection - predicate  indicate the selection list of defined fileds with alias 
//         PO_ITEMS:Association to many ItemView on PO_ITEMS.ProductKey = $projection.ProductId

//     }into{
//         NODE_KEY as ![ProductId],
//         DESCRIPTION as ![ProductName],
//         CATEGORY as ![Category],
//         SUPPLIER_GUID.BP_ID as ![SupplierId],
//         SUPPLIER_GUID.COMPANY_NAME as ![SupplierName],
//         SUPPLIER_GUID.ADDRESS_GUID.COUNTRY as ![Country],
//         // Expose association @ runtime the data will be loaded on demand lazy loading
//         PO_ITEMS as ![To_Items] 
//     };
//     // create a consumption view -view on view,aggregation
//     define view CProductSalesAbalytics as 
//     select from ProductView
//     {
//         key ProductName,
//         Country,
//         sum(To_Items.GrossAmount) as ![TotalPurchaseAmount] : Decimal(15,2),
//         To_Items.CurrencyCode,
//     }
//     group by ProductName,Country,To_Items.CurrencyCode;
// }


namespace mycapapp.myviews;

using { mycapapp.db.master, mycapapp.db.transaction } from './data-model';

context CDSViews {

    define view POWorklist as 
    select from transaction.purchaseorder {
        key PO_ID as PurchseOrderId,
        key Items.PO_ITEM_POS as ItemPosition,
        PARTNER_GUID.BP_ID as PartnerGuid,
        Items.GROSS_AMOUNT as GrossAmount,
        Items.NET_AMOUNT as NetAmount,
        Items.TAX_AMOUNT as TaxAmount,
        Items.CURRENCY as CurrencyCode,
        OVERALL_STATUS as Status,
        Items.PRODUCT_GUID.CATEGORY as Category,
        Items.PRODUCT_GUID.DESCRIPTION as ProductName,
        PARTNER_GUID.ADDRESS_GUID.COUNTRY as Country,
        PARTNER_GUID.ADDRESS_GUID.CITY as City
    };

    define view ProductHelpView as 
    select from master.product {
        key NODE_KEY,
        PRODUCT_ID as ProductId,
        DESCRIPTION as ProductName,
        CATEGORY as Category,
        PRICE as Price,
        CURRENCY_code as CurrencyCode,
        SUPPLIER_GUID.COMPANY_NAME as SupplierName
    };

    define view ItemView as 
    select from transaction.poitems {
        PARENT_KEY.PARTNER_GUID.NODE_KEY as SupplierId,
        PRODUCT_GUID.NODE_KEY as ProductKey,
        GROSS_AMOUNT as GrossAmount,
        NET_AMOUNT as NetAmount,
        TAX_AMOUNT as TaxAmount,
        CURRENCY as CurrencyCode,
        PARENT_KEY.OVERALL_STATUS as Status
    };

    define view ProductView as  
    select from master.product
    mixin {
        PO_ITEMS: Association to many ItemView 
            on PO_ITEMS.ProductKey = $projection.ProductId
    }
    into {
        NODE_KEY as ProductId,
        DESCRIPTION as ProductName,
        CATEGORY as Category,
        SUPPLIER_GUID.BP_ID as SupplierId,
        SUPPLIER_GUID.COMPANY_NAME as SupplierName,
        SUPPLIER_GUID.ADDRESS_GUID.COUNTRY as Country,
        PO_ITEMS as To_Items
    };

    define view CProductSalesAbalytics as 
    select from ProductView {
        key ProductName,
        Country,
        sum(To_Items.GrossAmount) as TotalPurchaseAmount : Decimal(15,2),
        To_Items.CurrencyCode as CurrencyCode
    }
    group by ProductName, Country, To_Items.CurrencyCode;

}