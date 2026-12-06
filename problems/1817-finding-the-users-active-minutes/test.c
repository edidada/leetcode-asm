#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findingUsersActiveMinutes(int **logs, int logsSize, int *logsColSize,
                              int k, int *returnSize);

static void check_case(int **logs, int n, int k, int *expected, int expected_n)
{
    int col[8] = {2, 2, 2, 2, 2, 2, 2, 2};
    int return_size = -1;
    int *result = findingUsersActiveMinutes(logs, n, col, k, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int r1[] = {0, 5};
    int r2[] = {1, 2};
    int r3[] = {0, 2};
    int r4[] = {0, 5};
    int r5[] = {1, 3};
    int *logs1[] = {r1, r2, r3, r4, r5};
    int e1[] = {0, 2, 0, 0, 0};
    check_case(logs1, 5, 5, e1, 5);

    int s1[] = {1, 1};
    int s2[] = {2, 2};
    int s3[] = {2, 3};
    int *logs2[] = {s1, s2, s3};
    int e2[] = {1, 1, 0, 0};
    check_case(logs2, 3, 4, e2, 4);

    int t1[] = {1, 1};
    int *logs3[] = {t1};
    int e3[] = {1};
    check_case(logs3, 1, 1, e3, 1);

    int u1[] = {1, 2};
    int u2[] = {2, 3};
    int u3[] = {3, 4};
    int *logs4[] = {u1, u2, u3};
    int e4[] = {1, 1, 1};
    check_case(logs4, 3, 3, e4, 3);

    int v1[] = {0, 1};
    int v2[] = {0, 1};
    int v3[] = {1, 1};
    int *logs5[] = {v1, v2, v3};
    int e5[] = {2, 0};
    check_case(logs5, 3, 2, e5, 2);

    puts("1817. Finding the Users Active Minutes: OK");
    return 0;
}
