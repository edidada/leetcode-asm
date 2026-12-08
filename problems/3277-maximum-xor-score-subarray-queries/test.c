#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *maximumSubarrayXor(int *nums, int numsSize, int **queries,
                        int queriesSize, int *queriesColSize, int *returnSize);

int main(void)
{
    int n1[] = {2, 8, 4, 32, 16, 1};
    int q0[] = {0, 2};
    int q1[] = {1, 2};
    int q2[] = {0, 5};
    int *qs1[] = {q0, q1, q2};
    int cols1[] = {2, 2, 2};
    int rs;
    int *r = maximumSubarrayXor(n1, 6, qs1, 3, cols1, &rs);
    CHECK_EQ_INT(rs, 3);
    int e1[] = {12, 12, 60};
    CHECK_INT_ARRAY(r, e1, 3);

    int n2[] = {0};
    int p0[] = {0, 0};
    int *qs2[] = {p0};
    int cols2[] = {2};
    r = maximumSubarrayXor(n2, 1, qs2, 1, cols2, &rs);
    CHECK_EQ_INT(rs, 1);
    int e2[] = {0};
    CHECK_INT_ARRAY(r, e2, 1);

    int n3[] = {1, 2};
    int t0[] = {0, 0};
    int t1[] = {0, 1};
    int t2[] = {1, 1};
    int *qs3[] = {t0, t1, t2};
    int cols3[] = {2, 2, 2};
    r = maximumSubarrayXor(n3, 2, qs3, 3, cols3, &rs);
    CHECK_EQ_INT(rs, 3);
    int e3[] = {1, 3, 2};
    CHECK_INT_ARRAY(r, e3, 3);

    int n4[] = {5, 5, 5};
    int u0[] = {0, 2};
    int *qs4[] = {u0};
    int cols4[] = {2};
    r = maximumSubarrayXor(n4, 3, qs4, 1, cols4, &rs);
    CHECK_EQ_INT(rs, 1);
    int e4[] = {5};
    CHECK_INT_ARRAY(r, e4, 1);

    puts("3277. Maximum XOR Score Subarray Queries: OK");
    return 0;
}
