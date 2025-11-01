const cds = require('@sap/cds')

module.exports = class CatalogService extends cds.ApplicationService { init() {

  const { Orders } = cds.entities('CatalogService')

  this.before (['READ'], Orders, async (req) => {
    const userRegion = req.user.attr.region;
    // Apply filter
    if (!req.user.is('Admin')) {
      req.query.where({ region: userRegion });
    }
  })
  // this.after ('READ', Orders, async (orders, req) => {
  //   console.log('After READ Orders', orders)
  // })


  return super.init()
}}
