// module.exports = (srv) => {
//   // handler
// srv.on('getTotalPOAmount', async (req) => {
//     const { partnerID } = req.data;

//     const result = await db.run(
//         SELECT.one('SUM(GROSS_AMOUNT) as total')
//         .from('mycapapp.db.transaction.purchaseorder')
//         .where({ 'PARTNER_GUID.BP_ID': partnerID })
//     );
//     return result.total ?? 0;
// });


// }
const cds = require('@sap/cds');

module.exports = async (srv) => {

    const db = await cds.connect.to('db');

    // FUNCTION - Get Total PO Amount by Partner
    srv.on('getTotalPOAmount', async (req) => {
        const { partnerID } = req.data;

        const { purchaseorder } = db.entities('mycapapp.db.transaction');

        const result = await db.run(
            SELECT.one('SUM(GROSS_AMOUNT) as total')
            .from(purchaseorder)
            .where({ 'PARTNER_GUID.BP_ID': partnerID })
        );
        return result.total ?? 0;
    });

    // ACTION - Close Purchase Order
    srv.on('closePurchaseOrder', async (req) => {
        const { poID } = req.data;

        const { purchaseorder } = db.entities('mycapapp.db.transaction');

        await db.run(
            UPDATE(purchaseorder)
            .set({ OVERALL_STATUS: 'C', LIFECYCLE_STATUS: 'C' })
            .where({ PO_ID: poID })
        );
        return `Purchase Order ${poID} has been closed successfully`;
    });

}