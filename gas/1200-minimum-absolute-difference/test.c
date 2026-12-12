#include <stdbool.h>
#include "test_util.h"

int **minimumAbsDifference(int *arr, int arrSize, int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a[] = {4, 2, 1, 3};
    int rs = 0, *cols = 0;
    int **r = minimumAbsDifference(a, 4, &rs, &cols);
    CHECK_EQ_INT(rs, 3);
    for (int i = 0; i < 3; i++) {
        CHECK_EQ_INT(r[i][1] - r[i][0], 1);
    }
    CHECK_EQ_INT(r[0][0], 1);
    CHECK_EQ_INT(r[0][1], 2);

    int b[] = {1, 3, 6, 10, 15};
    int rs2 = 0, *cols2 = 0;
    int **r2 = minimumAbsDifference(b, 5, &rs2, &cols2);
    CHECK_EQ_INT(rs2, 1);
    CHECK_EQ_INT(r2[0][0], 1);
    CHECK_EQ_INT(r2[0][1], 3);

    puts("1200. Minimum Absolute Difference: OK");
    return 0;
}