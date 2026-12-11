#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long countExcellentPairs(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 1};
    CHECK_EQ_INT(countExcellentPairs(a1, 4, 3), 5);

    int a2[] = {5, 1, 1};
    CHECK_EQ_INT(countExcellentPairs(a2, 3, 10), 0);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(countExcellentPairs(a3, 3, 2), 1);

    int a4[] = {1, 2};
    CHECK_EQ_INT(countExcellentPairs(a4, 2, 2), 4);

    int a5[] = {7};
    CHECK_EQ_INT(countExcellentPairs(a5, 1, 3), 1);

    puts("2354. Number of Excellent Pairs: OK");
    return 0;
}
