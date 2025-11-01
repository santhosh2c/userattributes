using { managed } from '@sap/cds/common';
namespace userattributes.db;



entity Orders : managed {
  key ID : UUID;
  orderNumber : String;
  amount : Decimal;
  region : String;  // Will be filtered by user's region
  // other fields...
}

// Add restriction based on user attribute
annotate Orders with @restrict: [
  {
    grant: 'READ',
    to: 'RegionalUser',
    where: 'region = $user.region'  // Filter by user attribute
  },
  {
    grant: '*',
    to: 'Admin'
  }
];