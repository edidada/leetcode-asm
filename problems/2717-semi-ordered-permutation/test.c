#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int semiOrderedPermutation(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 4, 3};
    CHECK_EQ_INT(semiOrderedPermutation(a1, 4), 2);

    int a2[] = {2, 4, 1, 3};
    CHECK_EQ_INT(semiOrderedPermutation(a2, 4), 3);

    int a3[] = {1, 3, 4, 2, 5};
    CHECK_EQ_INT(semiOrderedPermutation(a3, 5), 0);

    int a4[] = {3, 2, 1, 4};
    CHECK_EQ_INT(semiOrderedPermutation(a4, 4), 2);

    int a5[] = {1};
    CHECK_EQ_INT(semiOrderedPermutation(a5, 1), 0);

    puts("2717. Semi-Ordered Permutation: OK");
    return 0;
}
