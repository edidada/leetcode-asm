#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int *bestCoordinate(int **towers, int towersSize, int *towersColSize,
                    int *returnSize);

static void check_case(int **towers, int n, int *expected)
{
    int col_sizes[16];
    for (int i = 0; i < n; ++i)
        col_sizes[i] = 2;

    int return_size = -1;
    int *result = bestCoordinate(towers, n, col_sizes, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK_INT_ARRAY(result, expected, 2);
}

int main(void)
{
    int t1a[] = {1, 2, 5};
    int t1b[] = {2, 1, 7};
    int t1c[] = {3, 1, 9};
    int *t1[] = {t1a, t1b, t1c};
    int e1[] = {2, 1};
    check_case(t1, 3, e1);

    int t2a[] = {23, 11, 21};
    int *t2[] = {t2a};
    int e2[] = {23, 11};
    check_case(t2, 1, e2);

    int t3a[] = {0, 0, 1};
    int t3b[] = {1, 0, 3};
    int *t3[] = {t3a, t3b};
    int e3[] = {1, 0};
    check_case(t3, 2, e3);

    puts("1620. Coordinate with Maximum Network Quality: OK");
    return 0;
}
