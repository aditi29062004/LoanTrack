
import pandas as pd
from pathlib import Path


SELECTED_COLUMNS = [
    "id",
    "loan_amnt",
    "funded_amnt",
    "installment",
    "int_rate",
    "annual_inc",
    "issue_d",
    "loan_status",
    "grade",
    "purpose",
    "total_pymnt",
    "total_rec_prncp",
    "total_rec_int",
    "total_rec_late_fee",
    "out_prncp",
    "last_pymnt_d",
    "last_pymnt_amnt",
    "recoveries"
]

NUMERIC_COLUMNS = [
    "loan_amnt",
    "funded_amnt",
    "installment",
    "int_rate",
    "annual_inc",
    "total_pymnt",
    "total_rec_prncp",
    "total_rec_int",
    "total_rec_late_fee",
    "out_prncp",
    "last_pymnt_amnt",
    "recoveries"
]

DATE_COLUMNS = ["issue_d", "last_pymnt_d"]

CHUNK_SIZE = 100000

def load_data_in_chunks(raw_file, chunksize=CHUNK_SIZE):
    """
    Read the raw LendingClub dataset in chunks.

    This avoids loading the entire dataset into memory.
    """
    return pd.read_csv(
        raw_file,
        usecols=SELECTED_COLUMNS,
        chunksize=chunksize,
        low_memory=False
    )


def clean_chunk(chunk):
    """
    Apply cleaning rules to a single chunk of loan records.
    """

    chunk = chunk.copy()

    # Exclude records missing core analytical fields
    incomplete_mask = (
        chunk["loan_status"].isna() |
        chunk["funded_amnt"].isna()
    )

    chunk = chunk.loc[~incomplete_mask].copy()

    # Clean loan ID
    chunk["id"] = chunk["id"].astype("string").str.strip()

    # Convert numeric columns
    for col in NUMERIC_COLUMNS:
        chunk[col] = pd.to_numeric(
            chunk[col],
            errors="coerce"
        )

    # Convert date columns
    for col in DATE_COLUMNS:
        chunk[col] = pd.to_datetime(
            chunk[col],
            format="%b-%Y",
            errors="coerce"
        )

    # Correct tiny negative floating-point residuals
    tiny_negative_mask = (
        (chunk["total_rec_late_fee"] < 0) &
        (chunk["total_rec_late_fee"] > -0.000001)
    )

    chunk.loc[
        tiny_negative_mask,
        "total_rec_late_fee"
    ] = 0

    return chunk


def clean_dataset(raw_file, output_file, chunksize=CHUNK_SIZE):
    """
    Clean the complete dataset in chunks and export the result.
    """

    output_file = Path(output_file)
    output_file.parent.mkdir(parents=True, exist_ok=True)

    # Remove previous output to prevent duplicate appending
    if output_file.exists():
        output_file.unlink()

    total_original = 0
    total_cleaned = 0
    total_excluded = 0
    total_adjusted = 0

    first_chunk = True

    for chunk in load_data_in_chunks(raw_file, chunksize):

        total_original += len(chunk)

        # Count incomplete records before cleaning
        incomplete_mask = (
            chunk["loan_status"].isna() |
            chunk["funded_amnt"].isna()
        )

        total_excluded += incomplete_mask.sum()

        # Count tiny negative late fees before cleaning
        adjusted_mask = (
            (chunk["total_rec_late_fee"] < 0) &
            (chunk["total_rec_late_fee"] > -0.000001)
        )

        total_adjusted += adjusted_mask.sum()

        # Apply cleaning
        cleaned_chunk = clean_chunk(chunk)

        # Export cleaned chunk
        cleaned_chunk.to_csv(
            output_file,
            mode="w" if first_chunk else "a",
            header=first_chunk,
            index=False
        )

        total_cleaned += len(cleaned_chunk)
        first_chunk = False

    summary = {
        "original_records": total_original,
        "cleaned_records": total_cleaned,
        "excluded_records": total_excluded,
        "adjusted_late_fees": total_adjusted,
        "output_file": str(output_file)
    }

    return summary


def generate_quality_report(cleaned_file, report_file):
    """
    Generate a data-quality report for the cleaned dataset.
    """

    missing_counts = pd.Series(0, index=SELECTED_COLUMNS)
    total_records = 0
    duplicate_ids = 0
    negative_late_fees = 0
    unique_ids = set()

    for chunk in pd.read_csv(
        cleaned_file,
        chunksize=CHUNK_SIZE,
        low_memory=False,
        dtype={"id": "string"}
    ):

        total_records += len(chunk)

        missing_counts += chunk[SELECTED_COLUMNS].isna().sum()

        duplicate_ids += chunk["id"].duplicated().sum()
        duplicate_ids += chunk["id"].isin(unique_ids).sum()
        unique_ids.update(chunk["id"].dropna())

        negative_late_fees += (
            chunk["total_rec_late_fee"] < 0
        ).sum()

    report = pd.DataFrame({
        "column": SELECTED_COLUMNS,
        "missing_count": missing_counts.values,
        "missing_percentage": (
            missing_counts.values / total_records * 100
        ).round(4)
    })

    report_file = Path(report_file)
    report_file.parent.mkdir(parents=True, exist_ok=True)

    report.to_csv(report_file, index=False)

    summary = {
        "total_records": total_records,
        "total_columns": len(SELECTED_COLUMNS),
        "unique_ids": len(unique_ids),
        "duplicate_ids": duplicate_ids,
        "negative_late_fees": negative_late_fees,
        "missing_values": int(missing_counts.sum()),
        "report_file": str(report_file)
    }

    return summary, report

