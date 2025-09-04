#!/bin/bash

TSV_HEADER=$(head -n 1 $1 | tr '\t' '\n' | nl)

if echo "$TSV_HEADER" | grep -q 'run_accession'; then
    RUN_ACCESSION_COLUMN_INDEX=$(echo "$TSV_HEADER" | grep "run_accession" | grep -Po "[0-9]{1,2}")
    echo "$RUN_ACCESSION_COLUMN_INDEX"
else
    echo "Run accession information not found. Make sure to download filereport with run_accession option ticked."
    exit 1
fi

if echo "$TSV_HEADER" | grep -q 'scientific_name'; then
    SCIENTIFIC_NAME_COLUMN_INDEX=$(echo "$TSV_HEADER" | grep "scientific_name" | grep -Po "[0-9]{1,2}")
else
    echo "Scientific name information not found. Make sure to download filereport with scientific_name option ticked."
    exit 1
fi

if echo "$TSV_HEADER" | grep -q 'fastq_ftp'; then
    FASTQ_FTP_COLUMN_INDEX=$(echo "$TSV_HEADER" | grep "fastq_ftp" | grep -Po "[0-9]{1,2}")
else
    echo "FTP access information not found. Make sure to download filereport with fastq_ftp option ticked."
    exit 1
fi

REDUCED_TSV=$(awk -F '\t' -v r="$RUN_ACCESSION_COLUMN_INDEX" -v sp="$SCIENTIFIC_NAME_COLUMN_INDEX" -v ftp="$FASTQ_FTP_COLUMN_INDEX" \
'{ 
    gsub(/ /, "_", $sp); 
    split($ftp, ftps, ";");
    print $r,$sp,ftps[1],ftps[2]
}' "$1") 

echo "$REDUCED_TSV" >> reduced_filereport.tsv