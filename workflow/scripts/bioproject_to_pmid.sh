# Extract pubmed id for each bioproject
while read -u 3 -r BIOPROJECT; do
	echo Fetching data for $BIOPROJECT ...
	efetch -db bioproject -id $BIOPROJECT -format xml > out.xml
	PMID="$(cat out.xml | xtract -pattern ProjectDescr -element Publication@id)"
        NEWBIOPROJECT="$(cat out.xml | xtract -pattern ProjectID -element ArchiveID@accession)"
        echo "$NEWBIOPROJECT, $PMID" >> athal_pmids.txt
done 3<athal_bioprojects.txt

# delete intermediate files
rm out.xml
