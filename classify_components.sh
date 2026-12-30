N=$(grep -cve '^[[:space:]]*$' components.txt)

echo "Found $N components."

sbatch --array=1-${N}%10 automated_classifications.sh
