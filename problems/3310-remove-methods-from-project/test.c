#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *remainingMethods(int n, int k, int **invocations, int invocationsSize,
                      int *invocationsColSize, int *returnSize);

static void check_case(int n, int k, int **inv, int inv_size, const int *expected,
                       int expected_size)
{
    int col = 2;
    int return_size = -1;
    int *result = remainingMethods(n, k, inv, inv_size, &col, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int r1[] = {1, 2};
    int r2[] = {0, 1};
    int r3[] = {3, 2};
    int *inv1[] = {r1, r2, r3};
    int e1[] = {0, 1, 2, 3};
    check_case(4, 1, inv1, 3, e1, 4);

    int s1[] = {1, 2};
    int s2[] = {0, 2};
    int s3[] = {0, 1};
    int s4[] = {3, 4};
    int *inv2[] = {s1, s2, s3, s4};
    int e2[] = {3, 4};
    check_case(5, 0, inv2, 4, e2, 2);

    int t1[] = {1, 2};
    int t2[] = {0, 1};
    int t3[] = {2, 1};
    int *inv3[] = {t1, t2, t3};
    int e3[] = {0, 1, 2};
    check_case(3, 2, inv3, 3, e3, 3);

    int e4[] = {0};
    check_case(2, 1, NULL, 0, e4, 1);

    int u1[] = {0, 1};
    int u2[] = {1, 2};
    int u3[] = {2, 3};
    int *inv5[] = {u1, u2, u3};
    int e5[] = {4, 5};
    check_case(6, 0, inv5, 3, e5, 2);

    puts("3310. Remove Methods From Project: OK");
    return 0;
}
