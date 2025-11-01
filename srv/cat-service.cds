using userattributes.db as my from '../db/schema';

service CatalogService {
    @readonly entity Orders as projection on my.Orders;
}
