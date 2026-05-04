module.exports = cds.service.impl(async function () {
    const { EmployeeSet } = this.entities;  // ← Fixed: entites → entities

    this.before([UPDATE, CREATE], EmployeeSet, (req) => {

        console.log("vachhindi", req.data);  // ← Fixed: removed +, added comma
        const employeeId = req.NODE_KEY;


    });
});