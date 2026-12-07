#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long countBadPairs(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 1, 3, 3};
    CHECK_EQ_INT(countBadPairs(a1, 4), 5);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(countBadPairs(a2, 5), 0);

    int a3[] = {1, 1};
    CHECK_EQ_INT(countBadPairs(a3, 2), 1);

    int a4[] = {1, 2, 1};
    CHECK_EQ_INT(countBadPairs(a4, 3), 2);

    int a5[] = {7};
    CHECK_EQ_INT(countBadPairs(a5, 1), 0);

    puts("2364. Count Number of Bad Pairs: OK");
    return 0;
}
