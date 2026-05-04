// refer a resuable module form sap library wich cotain many aspects and types
// contains many entites and aspects that we can refer in entites
// using { cuid } from '@sap/cds/common';
using { mycapapp.commons} from './commons.cds';

// name space represnts a unique id of our project
// we ccan diffrentiate projects of diffrent companies
// e.g, company.project.team --> ibm.fin.app, ibm.hr.payroll


namespace mycapapp.db;

//context reprents the specific usage of the entities - groupping
// e.g. context for master, transaction

context master {
    entity businesspartner  {
        key NODE_KEY : commons.Guid;
        BP_ROLE : String(2);
        EMAIL_ADDRESS : String(105);
        PHONE_NUMBER : String(32);
        FAX_NUMBER  : String(32);
        WEB_ADDRESS : String(44);
        ADDRESS_GUID : Association to one address;
        BP_ID : String(32);
        COMPANY_NAME : String(250);     
    }


    entity address {
    key NODE_KEY    : commons.Guid;
    CITY        : String(44);
    POSTAL_CODE     : String(8);
    STREET    : String(44);
    BUILDING  : String(128);
    COUNTRY         : String(44);
    ADDRESS_TYPE : String(44);
    VAL_START_DATE : Date;
    VAL_END_DATE  : Date;
    LATITUDE    : Decimal(9,6);
    LONGITUDE : Decimal(9,6);
    businesspartner : Association to many businesspartner on
                        businesspartner.ADDRESS_GUID = $self;
    }

 entity employees {
        key NODE_KEY : commons.Guid;
        nameFirst: String(40);
        nameLast: String(40);
        nameInitials: String(40);
        sex: commons.Gender;
        language: String(1);
        phoneNumber: commons.PhoneNumber;
        email: commons.Email;
        CURRENCY: String(4);
        salaryAmount: commons.AmountT;
        accountNumber: String(16);
        bankId: String(8);
        bankName: String(64);
        currencyCode : commons.Currency;

    }
    
        entity product {
        key NODE_KEY : commons.Guid;
        PRODUCT_ID:String(28);
        TYPE_CODE:String(32);
        CATEGORY : String(32);
        DESCRIPTION : String(255);
        SUPPLIER_GUID: Association to businesspartner;
        TAX_TARRIF_CODE:Integer;
        MEASURE_UNIT:String(2);
        WEIGHT_MEASURE : Decimal(5,2);
        WEIGHT_UNIT: String(2);
        CURRENCY_code:String(4);
        PRICE :Decimal(15, 2);
        WIDTH:Decimal(15,2);
        HEIGHT :Decimal(15, 2);
        DIM_UNIT:String(2);
        
    }
     
}

    context transaction {
        entity purchaseorder : commons.Amount {
            key NODE_KEY:commons.Guid;
            PO_ID : String(40);
            PARTNER_GUID : Association to one master.businesspartner;
            LIFECYCLE_STATUS : String(1);
            OVERALL_STATUS : String(1);
            Items : Composition of many poitems on Items.PARENT_KEY = $self;

        };
        entity poitems : commons.Amount {
            key NODE_KEY : commons.Guid;
            PARENT_KEY : Association to one purchaseorder;
            PO_ITEM_POS : Integer;
            PRODUCT_GUID : Association to one master.product;
            
        }
        
    }


