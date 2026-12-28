---@meta

---The schema_validator subtable of XHelpers.
---@class XHelpers.schema_validator
XHelpers.schema_validator = {}

---Checks the data and schema, then validates the structure. Returns a success flag and errors.
---
---**In-game check:** answers, gave `false` and the reason, for data that does not fit its schema: Non-map data passed! Type passed is: table.
---
---It read `properties` and `type` from `tableSchema`.
---
---Example `XHelpers.schema_validator.validate(tableData, tableSchema)`.
---@param tableData any
---@param tableSchema any
---@return boolean
---@return table
function XHelpers.schema_validator.validate(tableData, tableSchema) end
