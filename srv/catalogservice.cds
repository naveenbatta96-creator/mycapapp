using { mycapapp.db.master  , mycapapp.db.transaction  } from '../db/data-model';
using { mycapapp.myviews} from '../db/CDSViews';


service CatalogService {
    // Expose Master ,transaction Data Entities
    entity EmployeeSet  as projection on master.employees;
    entity BusinessPartnerSet as projection on master.businesspartner;
    entity AddressSet as projection on master.address;
    entity POs as projection on transaction.purchaseorder;
    entity POItems as projection on transaction.poitems;

    // expose entity set

    entity ProductSet as projection on myviews.CDSViews.ProductHelpView;
    }
