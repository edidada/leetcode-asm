#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *solveQueries(int *nums, int numsSize, int *queries, int queriesSize,
                  int *returnSize);

int main(void)
{
    int a[] = {1, 2, 1, 1, 3};
    int qa[] = {0, 2, 3, 4};
    int n = 0;
    int *r = solveQueries(a, 5, qa, 4, &n);
    int ea[] = {2, 1, 1, -1};
    CHECK_EQ_INT(n, 4);
    CHECK_INT_ARRAY(r, ea, 4);

    int b[] = {1, 2, 3, 1};
    int qb[] = {0, 3, 1};
    r = solveQueries(b, 4, qb, 3, &n);
    int eb[] = {1, 1, -1};
    CHECK_EQ_INT(n, 3);
    CHECK_INT_ARRAY(r, eb, 3);

    int c[] = {5, 5};
    int qc[] = {0, 1};
    r = solveQueries(c, 2, qc, 2, &n);
    int ec[] = {1, 1};
    CHECK_EQ_INT(n, 2);
    CHECK_INT_ARRAY(r, ec, 2);

    int d[] = {7};
    int qd[] = {0};
    r = solveQueries(d, 1, qd, 1, &n);
    int ed[] = {-1};
    CHECK_EQ_INT(n, 1);
    CHECK_INT_ARRAY(r, ed, 1);

    puts("3488. Closest Equal Element Queries: OK");
    return 0;
}
