using { mycapapp.db as db  } from '../db/data-model';


// // service Myservice {
// //     entity BusinessPartners as projection on db.master.businesspartner; 
// //     entity Product as projection on db.master.product;        
// //     entity Employees as projection on db.master.employees;  
// //     entity Address as projection on db.master.address;        
      
    

    // }
// using { mycapapp.myviews.CDSViews as views } from '../db/CDSViews';

// service Myservice {

//     entity POWorklist        as projection on views.POWorklist;

//     entity ProductHelpView   as projection on views.ProductHelpView;

//     entity ItemView          as projection on views.ItemView;

//     entity ProductView       as projection on views.ProductView;

//     entity ProductSalesAnalytics as projection on views.CProductSalesAbalytics;

// }

using { mycapapp.myviews.CDSViews as views } from '../db/CDSViews';

service Myservice {

    entity POWorklist        as projection on views.POWorklist;

    entity ProductHelpView   as projection on views.ProductHelpView;

    entity ItemView          as projection on views.ItemView;

    entity ProductView       as projection on views.ProductView;

    entity ProductSalesAnalytics as projection on views.CProductSalesAbalytics;

    entity employees         as projection on db.master.employees;

    //action 
    
    function getTotalPOAmount(partnerID: String) returns Decimal;
    
}