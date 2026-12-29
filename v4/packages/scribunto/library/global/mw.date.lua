---@meta mw.date

---The date library provides Date objects, which represent calendar dates, and DateDiff objects, which represent the difference between two dates. Use them to check that a date exists, add or subtract days, compare dates, and compute differences in years, months, and days, such as a person's age. Dates have no time of day.
mw.date = {}

---Returns a [Date](lua://MwDate) object, or nil if:
---
---- `year`, `month`, or `day` is not a whole number
---- the date does not exist (such as February 30)
---- the year is outside -9999 to 9999
---
---Error if year, month, or day is not a number.
---
---@param year number
---@param month number
---@param day number
---@param options? table Reserved for future use.
---@return MwDate | nil
function mw.date.new(year, month, day, options) end

---Returns today's date in UTC as a [Date](lua://MwDate) object.
---
---The date changes at midnight UTC, not at midnight in the wiki's local time zone.
---
---@param options? table Reserved for future use.
---@return MwDate
function mw.date.getCurrentDate(options) end

---Read-only object representing a date.
---
---Use [mw.date.new()](lua://mw.date.new) to create a new date object.
---
---Supports the following options:
---- `tostring(date)`: Returns the date as `YYYY-MM-DD`, for example `2024-02-29` or `-0001-01-02`. To format a date for display (for years 0 and later), pass `tostring(date)` to [mw.language:formatDate()](lua://MwLanguage.formatDate).
---- `==`, `~=`, `<`, `<=`, `>`, `>=`: Compare two dates.
---- `date + n`, `date - n`: Return the date `n` days later or earlier, or `nil` if the result is outside the supported range. Raises an error unless `n` is a whole number on the right of the operator (`date + n`, not `n + date`). Convert strings with [tonumber()](lua://tonumber) first.
---- `date1 - date2`: Returns a [DateDiff](lua://DateDiff) object.
---
---@class MwDate
---@field year number The year in [astronomical numbering](https://en.wikipedia.org/wiki/Astronomical_year_numbering), from -9999 to 9999. Year 0 is 1 BC, and year -1 is 2 BC, and so on. Positive years are AD.
---@field month number The month, from 1 to 12.
---@field day number The day of the month, from 1 to 31.
local MwDate = {}

---Returns a [DateDiff](lua://DateDiff) object for date1 - date2.
---
---@param date2 MwDate The date to subtract from this date.
---@param options? table Reserved for future use.
---@return DateDiff
function MwDate:diff(date2, options) end

---Read-only object representing difference between two dates.
---
---Subtract two dates or use [MwDate:diff()](lua://MwDate.diff) to get a DateDiff object.
---
---@class DateDiff
---@field year number Whole years between the two dates. Use isNegative for the direction.
---@field month number Whole months left over after years, from 0 to 11. Use isNegative for the direction.
---@field day number Days left over after years and months. Use isNegative for the direction.
---@field totalDays number Total days between the two dates. Use isNegative for the direction.
---@field isNegative boolean True if the first date is earlier than the second date.
---@field isZero boolean True if the two dates are the same.
local DateDiff = {}

return mw.date
