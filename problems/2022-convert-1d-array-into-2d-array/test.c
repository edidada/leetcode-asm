#include <stdbool.h>
#include "test_util.h"

int **construct2DArray(int *original, int originalSize, int m, int n,
                       int *returnSize, int **returnColumnSizes);

int main(void)
{
    int a[4] = {1, 2, 3, 4};
    int rs = 0;
    int *rcs = 0;
    int **out = construct2DArray(a, 4, 2, 2, &rs, &rcs);
    CHECK_EQ_INT(rs, 2);
    CHECK_EQ_INT(rcs[0], 2);
    CHECK_EQ_INT(out[0][0], 1);
    CHECK_EQ_INT(out[0][1], 2);
    CHECK_EQ_INT(out[1][0], 3);
    CHECK_EQ_INT(out[1][1], 4);

    rs = 0;
    rcs = 0;
    int **out2 = construct2DArray(a, 4, 1, 4, &rs, &rcs);
    CHECK_EQ_INT(rs, 1);
    CHECK_EQ_INT(out2[0][3], 4);

    rs = 99;
    rcs = (int *)1;
    int **out3 = construct2DArray(a, 3, 2, 2, &rs, &rcs);
    CHECK_EQ_INT(rs, 0);
    CHECK(out3 == 0);

    puts("2022. Convert 1D Array Into 2D Array: OK");
    return 0;
}