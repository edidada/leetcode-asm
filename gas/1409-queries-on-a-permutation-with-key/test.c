#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *processQueries(int *queries, int queriesSize, int m, int *returnSize);

static void check_case(int *queries, int qn, int m,
                       int *expected, int expected_size)
{
    int return_size = -1;
    int *result = processQueries(queries, qn, m, &return_size);
    CHECK_EQ_INT(return_size, expected_size);
    CHECK_INT_ARRAY(result, expected, expected_size);
}

int main(void)
{
    int q1[] = {3, 1, 2, 1};
    int e1[] = {2, 1, 2, 1};
    check_case(q1, 4, 5, e1, 4);

    int q2[] = {4, 1, 2, 2};
    int e2[] = {3, 1, 2, 0};
    check_case(q2, 4, 4, e2, 4);

    int q3[] = {1, 2, 3};
    int e3[] = {0, 1, 2};
    check_case(q3, 3, 5, e3, 3);

    int q4[] = {3, 1};
    int e4[] = {2, 1};
    check_case(q4, 2, 3, e4, 2);

    puts("1409. Queries on a Permutation With Key: OK");
    return 0;
}
