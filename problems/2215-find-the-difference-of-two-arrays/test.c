#include <stdbool.h>
#include "test_util.h"

int **findDifference(int *nums1, int nums1Size, int *nums2, int nums2Size,
                     int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a[] = {1, 2, 3}, b[] = {2, 4, 6};
    int rs = 0, *cols = 0;
    int **r = findDifference(a, 3, b, 3, &rs, &cols);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(cols[0], 2);
    CHECK_EQ_INT(cols[1], 2);
    CHECK_EQ_INT(r[0][0], 1);
    CHECK_EQ_INT(r[0][1], 3);
    CHECK_EQ_INT(r[1][0], 4);
    CHECK_EQ_INT(r[1][1], 6);

    int c[] = {1, 2, 3, 3}, d[] = {1, 1, 2};
    int rs2 = 0, *cols2 = 0;
    int **r2 = findDifference(c, 4, d, 3, &rs2, &cols2);
    CHECK_EQ_INT(cols2[0], 1);
    CHECK_EQ_INT(r2[0][0], 3);
    CHECK_EQ_INT(cols2[1], 0);

    puts("2215. Find the Difference of Two Arrays: OK");
    return 0;
}