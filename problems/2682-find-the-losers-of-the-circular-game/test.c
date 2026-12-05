#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *circularGameLosers(int n, int k, int *returnSize);

static void check_case(int n, int k, const int *expected, int expected_n)
{
    int return_size = -1;
    int *result = circularGameLosers(n, k, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    int e1[] = {4, 5};
    check_case(5, 2, e1, 2);

    int e2[] = {2, 3, 4};
    check_case(4, 4, e2, 3);

    check_case(2, 1, NULL, 0);

    int e4[] = {2, 3, 5, 6};
    check_case(6, 3, e4, 4);

    int e5[] = {3};
    check_case(3, 1, e5, 1);

    int e6[] = {2, 4, 5, 6};
    check_case(6, 2, e6, 4);

    puts("2682. Find the Losers of the Circular Game: OK");
    return 0;
}
