---
name: pandas
description: Pandas DataFrame manipulation, cleaning, aggregation, joins, and time-series patterns. Use for pandas-specific analysis/transform code; not for general Python style or plotting.
---

# Pandas Best Practices

## Code Style and Structure
- Write concise, reproducible pandas code with clear variable names.
- Prefer vectorized operations and built-in methods over Python loops.
- Use method chaining for readable transformations; break long chains across lines.
- Make assumptions explicit (grain, keys, expected row counts, timezone).

## DataFrame Creation and I/O

- Use `pd.read_csv()`, `pd.read_excel()`, `pd.read_json()` with appropriate parameters
- Specify `dtype` parameter to ensure correct data types on load
- Use `parse_dates` for automatic datetime parsing
- Set `index_col` when the data has a natural index column
- Use `chunksize` for reading large files incrementally

## Data Selection
- Use `.loc[]` for label-based selection/assignment and `.iloc[]` for positional access.
- Avoid chained indexing/assignment (`df['a'][0]`, `df[df.x > 0]['y'] = ...`); assign with `.loc`.
- Use boolean masks for filtering; use `.query()` only when it improves readability.
- Use `.copy()` when slicing a DataFrame that will be modified independently.

## Method Chaining

- Prefer method chaining for data transformations when possible
- Use `.pipe()` for applying custom functions in a chain
- Chain operations like `.assign()`, `.query()`, `.groupby()`, `.agg()`
- Keep chains readable by breaking across multiple lines

## Data Cleaning and Validation

### Missing Data

- Check for missing data with `.isna()` and `.info()`
- Handle missing data appropriately: `.fillna()`, `.dropna()`, or imputation
- Use `pd.NA` for nullable integer and boolean types
- Document decisions about missing data handling

### Data Quality Checks
- Check shape, dtypes, nulls, and duplicates early (`.info()`, `.isna().sum()`, `.duplicated()`).
- Validate key assumptions after joins/grouping (row counts, uniqueness, unexpected nulls).
- Use `.describe()`/value counts for quick sanity checks.

### Type Conversion
- Convert types explicitly (`astype`, `to_datetime`, `to_numeric(errors='coerce')`).
- Use nullable dtypes where missingness matters (`Int64`, `boolean`, `string`, `pd.NA`).
- Use `category` for low-cardinality strings when it helps memory or semantics.
- Parse datetimes with `utc=True` or an explicit timezone when mixing sources.

## Grouping and Aggregation

### GroupBy Operations

- Use `.groupby()` for efficient aggregation operations
- Specify aggregation functions with `.agg()` for multiple operations
- Use named aggregation for clearer output column names
- Consider `.transform()` for broadcasting results back to original shape

### Pivot Tables and Reshaping

- Use `.pivot_table()` for multi-dimensional aggregation
- Use `.melt()` to convert wide to long format
- Use `.pivot()` to convert long to wide format
- Use `.stack()` and `.unstack()` for hierarchical index manipulation

## Performance Optimization

### Memory Efficiency

- Use categorical data types for low-cardinality strings
- Downcast numeric types when appropriate
- Use `pd.eval()` and `.eval()` for large expression evaluation

### Computation Speed
- Prefer vectorized operations and built-ins over row-wise `.apply()`.
- Avoid `.iterrows()`/`.itertuples()` unless there is no vectorized option.
- Use `.to_numpy()` (not `.values`) when passing data to NumPy/ML code.

### Avoiding Common Pitfalls
- Do not grow DataFrames row by row; collect records then `pd.DataFrame(...)`/`pd.concat(...)`.
- Avoid `inplace=True`; prefer assignment for clarity and chaining.
- Be explicit about index alignment; reset/index intentionally before merges or comparisons.
- Sort or set stable ordering before operations that depend on row order.

## Time Series Operations

- Use `DatetimeIndex` for time series data
- Leverage `.resample()` for time-based aggregation
- Use `.shift()` and `.diff()` for lag operations
- Use `.rolling()` and `.expanding()` for window calculations

## Merging and Joining

- Use `.merge()` for SQL-style joins
- Specify `how` parameter: 'inner', 'outer', 'left', 'right'
- Use `validate` parameter to check join cardinality
- Use `.concat()` for stacking DataFrames

## Key Conventions

- Import as `import pandas as pd`
- Use `snake_case` for column names when possible
- Document data sources and transformations
- Keep notebooks reproducible with clear cell execution order

