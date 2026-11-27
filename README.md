What is AirBnB Platform?
AirBnB is a leading online marketplace that connects people looking to rent out their homes with those seeking accommodations. Founded in 2008, the platform has grown exponentially, offering over 7 million listings in more than 220 countries and regions worldwide. AirBnB provides a wide range of lodging options, from single rooms and apartments to entire houses and unique properties like treehouses and castles. This diversity allows travelers to find accommodations that suit their preferences and budgets, while hosts can monetize their unused spaces.

Columns = 26
Rows = 102599 (contains duplicates and nulls)

541 duplicate rows.

### Neighbourhood Group — Data Quality Findings

- The dataset contains five expected NYC boroughs.
- 29 records have missing neighbourhood group values.
- 1 record contains the misspelled value `brookln` instead of `Brooklyn`.
- 1 record contains the misspelled value `manhatan` instead of `Manhattan`.
- **Cleaning required:** Correct spelling errors and investigate missing borough values before deciding how to handle them.

### Room Type
- Four distinct room types were identified.
- No missing values or apparent category inconsistencies.
- No cleaning required based on the current checks.

### Cancellation Policy
- Three cancellation policies were identified: moderate, strict, and flexible.
- 76 records contain missing values.
- No apparent spelling inconsistencies.
- Cleaning required: Investigate missing cancellation policy values and determine an appropriate treatment.

### Instant Bookable — Data Quality Findings

- The column contains two valid categories: True and False.
- 105 records contain missing values.
- No apparent inconsistencies in the existing categories.
- Cleaning required: Investigate missing values and determine how to handle them.

### Minimum Nights — Data Quality Findings

- 409 records contain missing values.
- The minimum value is -1,223 nights, which is invalid.
- The maximum value is 5,645 nights, which is highly suspicious.
- The median minimum stay is 3 nights, while the mean is approximately 8.14 nights.
- The difference between the mean and median suggests that extreme values may be influencing the average.
- 13 negative minimum-night values
- A maximum of 5,645 nights, which requires further investigation.
- **Cleaning required:** Investigate missing values, negative values, zero values, and unusually large minimum-night requirements.

### Availability 365 — Data Quality Findings

- 448 records contain missing availability values.
- The minimum availability is -10 days, which is invalid.
- The maximum availability is 3,677 days, which exceeds the expected maximum of 365 days.
- The mean availability is approximately 141 days, while the median is 96 days.
- **Cleaning required:** Investigate missing values and records with availability below 0 or above 365.

### Availability 365 — Additional Findings

- 448 records contain missing availability values.
- 3,214 records have availability values outside the valid range of 0–365 days.
- The minimum recorded availability is -10 days.
- The maximum recorded availability is 3,677 days.
- Repeated invalid values, including -10 and 426, suggest possible systematic data quality issues.
- **Cleaning required:** Investigate invalid and missing availability values before deciding whether to correct, exclude, or treat them as missing.

### Availability 365 — Final Data Quality Findings

- 448 records contain missing availability values.
- 432 records contain negative availability values.
- 2,782 records have availability greater than 365 days.
- A total of 3,662 records contain missing or invalid availability values (3.57% of the dataset).
- The minimum recorded availability is -10 days, while the maximum is 3,677 days.
- **Cleaning required:** Investigate and determine appropriate treatment for these records during the data cleaning phase.

### Price — Data Quality Findings

- The `price` column is currently stored as a string data type instead of a numeric type.
- Price values contain dollar signs ($) and thousands separators (,).
- These formatting characters must be removed before numerical analysis.
- 247 records contain missing price values. These will require investigation during data cleaning.
- **Cleaning required:** Convert the price column into a numeric data type and investigate missing, zero, negative, or unusually high prices.

### Price — Data Quality Findings

- The original price column is stored as text containing dollar signs and commas.
- 247 records have missing price values.
- A temporary numeric conversion was performed for exploratory analysis.
- The minimum price is $50, and the maximum is $1,200.
- The mean price is approximately $625.29, while the median is $624.
- No zero or negative prices were found among successfully converted values.
- **Cleaning required:** Convert prices into a numeric data type, verify that no additional missing values are introduced, and determine how to handle missing prices.

### Service Fee — Data Quality Findings

- The original `service fee` column is stored as text containing currency symbols.
- 273 records contain missing service fees.
- A temporary numeric conversion was performed without modifying the original DataFrame.
- Service fees range from $10 to $240.
- The mean service fee is approximately $125.03, while the median is $125.
- No zero or negative fees were observed among successfully converted values.
- **Cleaning required:** Convert the column to a numeric data type and determine how to handle missing values.

### Number of Reviews — Data Quality Findings

- 183 records contain missing review counts.
- The column is stored as `float64`, although review counts should be whole numbers.
- The minimum value is 0, which is valid.
- The maximum value is 1,024, which is high but not necessarily invalid.
- The mean is approximately 27.48 reviews, while the median is 7 reviews.
- The difference between the mean and median suggests a right-skewed distribution.
- **Cleaning required:** Investigate missing values and verify that all non-missing review counts are non-negative whole numbers before converting to an integer-compatible data type. Change from float64 to int64

### Reviews per Month — Data Quality Findings

- 15,879 records contain missing values (approximately 15.5%).
- The column uses `float64`, which is appropriate for monthly averages.
- The minimum is 0.01 reviews per month.
- The maximum is 90 reviews per month, which is unusually high and requires investigation.
- The mean is approximately 1.37, while the median is 0.74.
- **Cleaning required:** Investigate whether missing monthly review values correspond to listings with zero total reviews and examine unusually high values.

### Reviews per Month — Data Quality Findings

- 15,879 records contain missing values (approximately 15.5%).
- The column uses `float64`, which is appropriate for monthly averages.
- The minimum is 0.01 reviews per month.
- The maximum is 90 reviews per month, which is unusually high and requires investigation.
- The mean is approximately 1.37, while the median is 0.74.
- Of the 15,879 records with missing reviews per month values:
15,734 records have zero total reviews.
123 records have missing total review counts.
22 records have positive total review counts.
- **Cleaning required:** Investigate whether missing monthly review values correspond to listings with zero total reviews and examine unusually high values.
- Consider replacing missing monthly review values with zero for listings with zero total reviews, subject to confirming the metric's meaning.

- Preserve missing values for listings with unknown total review counts until further investigation.

- Investigate the 22 listings that have positive review counts but missing monthly review rates
### Reviews per Month — Additional Investigation

- 22 listings have positive total review counts but missing monthly review rates.
- Some of these listings have valid last-review dates, while others have missing dates.
- Missing last-review dates do not fully explain the missing monthly review rates.
- The available information is insufficient to reliably reconstruct the missing monthly review rates.
- **Cleaning consideration:** Preserve these 22 missing values unless a reliable method for calculating them is identified.
### Reviews per Month — More Investigation

- 182 listings have more than 10 reviews per month.
- The maximum recorded value is 90 reviews per month.
- Several listings have unusually high monthly review rates compared with the dataset's mean of 1.37.
- Some listings share identical names and review statistics despite having different listing IDs.
- These observations require further investigation but do not automatically indicate invalid data.
- **Cleaning consideration:** Retain unusually high values unless there is sufficient evidence that they are incorrect.

### Review Rate Number — Data Quality Findings

- 326 records contain missing rating values.
- All observed ratings fall between 1 and 5.
- No fractional ratings were observed.
- The mean rating is approximately 3.28, while the median is 3.
- The current `float64` data type is acceptable.
- **Cleaning consideration:** Investigate missing ratings and determine how to handle them without assuming a missing rating equals zero.

### Calculated Host Listing Count - Data Quality Findings
319 missing values were identified. The minimum is 1, the median is 1, and the maximum is 332. The column is stored as float64, although listing counts should be whole numbers. Further investigation is needed before converting it to Int64.The column contains 319 missing values and no fractional listing counts. All non-missing values are positive whole numbers. Conversion to nullable Int64 is recommended during data cleaning.

### Construction Year — Data Quality Findings

- 214 records contain missing construction years.
- The earliest recorded construction year is 2003.
- The latest recorded construction year is 2022.
- The median construction year is 2012.
- The column is stored as `float64`, although construction years should be whole numbers.
- The relatively narrow construction-year range requires further investigation to confirm the meaning and reliability of the column.
- **Cleaning consideration:** Verify that all non-missing years are whole numbers before converting to nullable `Int64`.

### Last Review — Data Quality Findings

- The `last review` column is currently stored as a string.
- Dates appear to follow the MM/DD/YYYY format in the inspected sample.
- 15,893 records contain missing last-review dates.
- The column should be converted to a datetime data type during cleaning.
- Missing last-review dates may be associated with listings that have zero reviews.
- **Cleaning required:** Investigate missing dates and verify that all non-missing dates can be converted successfully.
### Last Review — Missing Value Investigation

Of the 15,893 records with missing last-review dates:

- 15,734 records have zero total reviews.
- 124 records have missing total review counts.
- 35 records have positive total review counts.

**Cleaning considerations:**
- Missing last-review dates are expected for listings with zero reviews.
- Missing dates for listings with positive review counts require further investigation.
- Preserve missing dates rather than replacing them with arbitrary dates.
- Convert valid date strings to a datetime data type during cleaning.
- Last Review — Final Findings: The column contains 15,893 missing values and is currently stored as a string. All non-missing dates were successfully converted using the MM/DD/YYYY format without introducing additional missing values. Conversion to datetime is recommended during data cleaning.

### Last Review — Date Range Investigation

- Earliest recorded review date: July 11, 2012.
- Latest recorded review date: June 16, 2058.
- The latest date is in the future and is therefore invalid for a historical review.
- All non-missing date strings were successfully converted into datetime values.
- **Cleaning required:** Identify future review dates and investigate them before deciding whether to correct or mark them as missing.

### Last Review — Final Data Quality Findings

- 15,893 records contain missing last-review dates.
- The column is stored as a string rather than datetime.
- All non-missing date strings were successfully converted to datetime without introducing additional missing values.
- The earliest recorded review date is July 11, 2012.
- Two listings contain invalid future review dates: June 16, 2040, and June 16, 2058.
- 15,734 listings with missing last-review dates have zero total reviews.
- 35 listings with positive review counts have missing last-review dates.
- **Cleaning required:** Convert the column to datetime, preserve legitimate missing dates, and mark invalid future dates as missing unless reliable corrections can be established.

### Latitude and Longitude — Data Quality Findings

- Both columns use the appropriate `float64` data type.
- Latitude ranges from 40.499790 to 40.916970.
- Longitude ranges from -74.249840 to -73.705220.
- The coordinate ranges appear geographically plausible for New York City.
- 8 latitude values and 8 longitude values are missing.
- All 8 listings with missing latitude values also have missing longitude values. These listings cannot be accurately plotted on a map without additional location information. The missing coordinates will require consideration during data cleaning.
- **Cleaning consideration:** Investigate missing coordinates before deciding how to handle them. No obvious invalid coordinate ranges were identified.

### Neighbourhood — Data Quality Findings

- 224 unique neighbourhood names were identified.
- 16 records contain missing neighbourhood values.
- Bedford-Stuyvesant has the highest number of listing records (7,937), followed by Williamsburg (7,775).
- No obvious spelling inconsistencies were observed among the 15 most frequent neighbourhoods.
- The remaining neighbourhood names have not been fully validated.
- **Cleaning consideration:** Investigate missing values and check for inconsistent neighbourhood names before performing geographical analysis.

### Listing ID and Host ID — Data Quality Findings

- Both `id` and `host id` contain no missing values.
- The dataset contains 102,058 unique listing IDs.
- The dataset contains 102,057 unique host IDs.
- 541 listing IDs appear more than once beyond their first occurrence.
- The repeated listing ID count matches the 541 exact duplicate rows identified earlier.
- **Cleaning consideration:** Remove exact duplicate records and verify that listing IDs are unique afterward.
- Repeated host IDs are not necessarily errors because a host may manage multiple listings.

### Remaining Categorical Columns — Data Quality Findings

**Host Identity Verified**
- Contains two categories: `verified` and `unconfirmed`.
- 289 missing values.
- No obvious category inconsistencies.

**Country**
- All non-missing values are `United States`.
- 532 missing values.
- No obvious category inconsistencies.

**Country Code**
- All non-missing values are `US`.
- 131 missing values.
- No obvious category inconsistencies.

**Cleaning consideration:** Investigate missing values. The existing categorical values appear consistent.

### Remaining Text Columns — Data Quality Findings

- `NAME`: 250 missing values; string data type is appropriate.
- `host name`: 406 missing values; string data type is appropriate.
- `house_rules`: 52,131 missing values (approximately 50.8%); string data type is appropriate.
- `license`: 102,597 missing values (approximately 99.998%); string data type is appropriate.
- **Cleaning considerations:** Investigate missing listing and host names. Consider excluding `license` from the analytical dataset because almost all values are missing. Determine whether `house_rules` is relevant to the project before deciding how to handle it.

# Data Exploration Summary

## Dataset Overview
- Total records: 102,599
- Total columns: 26
- Exact duplicate records: 541
- Unique listing IDs: 102,058

## Main Data Quality Issues
- Missing values across multiple columns
- Incorrect data types in price, service fee, and last review
- Invalid minimum-night and availability values
- Misspelled neighbourhood groups
- Future review dates
- High missing-value percentages in house_rules and license

## Next Phase
Data cleaning and preparation using Python and Pandas.