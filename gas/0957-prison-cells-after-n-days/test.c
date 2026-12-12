#include "test_util.h"

int *prisonAfterNDays(int *cells, int cellsSize, int n, int *returnSize);

int main(void)
{
    int a[] = {0, 1, 0, 1, 1, 0, 0, 1};
    int n = 0;
    int *r = prisonAfterNDays(a, 8, 7, &n);
    int e1[] = {0, 0, 1, 1, 0, 0, 0, 0};
    CHECK_INT_ARRAY(r, e1, 8);

    int b[] = {1, 0, 0, 1, 0, 0, 1, 0};
    int *r2 = prisonAfterNDays(b, 8, 1000000000, &n);
    int e2[] = {0, 0, 1, 1, 1, 1, 1, 0};
    CHECK_INT_ARRAY(r2, e2, 8);
    puts("957. Prison Cells After N Days: OK");
    return 0;
}