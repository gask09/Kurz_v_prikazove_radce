# Kurz_v_prikazove_radce

[Minulý pokus o zápočet](https://github.com/gask09/metacentrum_zapocet
), docela pěkná věc (aspoň ta část v Pythonu), tak bych chtěl, aby to nezapadlo

Články pro wiki: 

[alias](https://cs.wikipedia.org/wiki/Alias_(Unix))

[printf](https://cs.wikipedia.org/wiki/Printf_(Unix))

[Seq](https://cs.wikipedia.org/wiki/Seq_(Unix))

[Fold](https://cs.wikipedia.org/wiki/Fold_(Unix))

[Odkaz](https://github.com/gask09/Rko_kurz_zapocet) na zápočet pro Rkový kurz

# Návod

Prerekvizity: 
* bash
* conda enviroment s GetOrganelle (viz [návod](https://github.com/Kinggerm/GetOrganelle?tab=readme-ov-file#installation--initialization)) s inicializovanými referencemi, aktivovaný před spuštěním druhého skriptu 

1. Stáhni si z ENA report/y skimmingových dat (např. https://www.ebi.ac.uk/ena/browser/view/PRJNA1131557) ve formátu **TSV** (report se pravděpodobně stáhne v .txt, ale to nevadí).

2. Report/y dej k proparsování skriptu `parse_filereport.sh`, každý samostatně, pokud jich je víc. Více reportů se proparsuje do jednoho souboru, opakované parsování jednoho identického reportu povede k duplikaci informací ve výsledném souboru. 
```
$ chmod +x parse_fileroprt.sh
$ ./parse_filereport.sh report.txt
```
3. Výstup skriptu `parse_filereport.sh` je .tsv soubor `reduced_filereport.tsv`. Ten slouží jako vstup pro druhý skript `assemble_plastomes.sh` , který obstarává stažení souborů z EMBL/ENA do /tmp, správné pročištění přes `fastp` a následné skládání plastomu pomocí GetOrganelle.

```
$ chmod +x assemble_plastomes.sh
$ ./assemble_plastomes.sh reduced_filereport.tsv
```
