#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *countServers(int n, int **logs, int logsSize, int *logsColSize,
                  int x, int *queries, int queriesSize, int *returnSize);

static void check_case(int n, int **logs, int logsSize, int x, int *queries,
                       int queriesSize, int *expected)
{
    int col[16];
    for (int i = 0; i < logsSize; ++i) {
        col[i] = 2;
    }
    int return_size = -1;
    int *result = countServers(n, logs, logsSize, col, x, queries,
                               queriesSize, &return_size);
    CHECK_EQ_INT(return_size, queriesSize);
    CHECK_INT_ARRAY(result, expected, queriesSize);
}

int main(void)
{
    int l1[] = {1, 3}, l2[] = {2, 6}, l3[] = {1, 5};
    int *logs1[] = {l1, l2, l3};
    int q1[] = {10, 11};
    int e1[] = {1, 2};
    check_case(3, logs1, 3, 5, q1, 2, e1);

    int m1[] = {2, 4}, m2[] = {2, 1}, m3[] = {1, 2}, m4[] = {3, 1};
    int *logs2[] = {m1, m2, m3, m4};
    int q2[] = {3, 4};
    int e2[] = {0, 1};
    check_case(3, logs2, 4, 2, q2, 2, e2);

    int k1[] = {1, 3};
    int *logs3[] = {k1};
    int q3[] = {2};
    int e3[] = {2};
    check_case(2, logs3, 1, 1, q3, 1, e3);

    puts("2747. Count Zero Request Servers: OK");
    return 0;
}
