#Code that runs before input
BEGIN {
    FS = ","; #delimiter for input file
    row_count = 0;
    total = 0;
}

#Code that runs for each line of input
{
    row_count++;
    row_sum = 0;

    # Calculate sum for the row
    for (i = 1; i <= NF; i++) {
        row_sum += $i;
        col_sums[i] += $i;

        # Keep track of the maximum number of columns
        if (i > max_cols) max_cols = i;
    }

    print "Total for row " row_count ": " row_sum;
    total += row_sum;
}

#Code that runs after input is processed and this is outputted
END {
    print "=========================";
    print "Rectangular matrix totals";
    print "=========================";
    print "Input file: prac.txt";

    # Print column totals
    for (i = 1; i <= max_cols; i++) {
        print "Total for column " i ": " col_sums[i];
    }

    print "Total for entire matrix: " total;
}

# How to run code :
# gawk -f matrix_totals.awk input.txt (in terminal)
# gawk -f matrix_totals.awk prac.txt (in terminal)
