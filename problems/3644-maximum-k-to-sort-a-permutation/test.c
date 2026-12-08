#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int sortPermutation(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 3, 2, 1};
    CHECK_EQ_INT(sortPermutation(a1, 4), 1);

    int a2[] = {0, 1, 3, 2};
    CHECK_EQ_INT(sortPermutation(a2, 4), 2);

    int a3[] = {3, 2, 1, 0};
    CHECK_EQ_INT(sortPermutation(a3, 4), 0);

    int a4[] = {0, 1, 2};
    CHECK_EQ_INT(sortPermutation(a4, 3), 0);

    int a5[] = {0, 2, 1};
    CHECK_EQ_INT(sortPermutation(a5, 3), 0);

    int a6[] = {0, 5, 2, 3, 4, 1};
    CHECK_EQ_INT(sortPermutation(a6, 6), 1);

    puts("3644. Maximum K to Sort a Permutation: OK");
    return 0;
}
