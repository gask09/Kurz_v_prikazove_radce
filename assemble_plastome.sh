#!/bin/bash

tail -n +2 $1 | while read -r LINE; do
    read -r ACCESSION_ID SPECIES FQ1_FTP FQ2_FTP <<< "$LINE"

    wget -nc -P "/tmp" "$FQ1_FTP"
    sleep 5
    wget -nc -P "/tmp" "$FQ2_FTP"

    fastp \
        -i /tmp/"${ACCESSION_ID}_1.fastq.gz" \
        -I /tmp/"${ACCESSION_ID}_2.fastq.gz" \
        -o "${SPECIES}_R1.fastq.gz" \
        -O "${SPECIES}_R2.fastq.gz" \
        --json "${ACCESSION_ID}.json" \
        --html "${ACCESSION_ID}.html" \
        -Q -g -w 11 -z 5

    rm /tmp/"${ACCESSION_ID}_1.fastq.gz" /tmp/"${ACCESSION_ID}_2.fastq.gz";


    get_organelle_from_reads.py \
    -1 "${SPECIES}_R1.fastq.gz" \
    -2 "${SPECIES}_R2.fastq.gz" \
    -o "${SPECIES}_plastome" \
    -F embplant_pt -t 11 -R 30

done