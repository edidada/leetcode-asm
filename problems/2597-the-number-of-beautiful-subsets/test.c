#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int beautifulSubsets(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 4, 6};
    CHECK_EQ_INT(beautifulSubsets(a1, 3, 2), 4);

    int a2[] = {1};
    CHECK_EQ_INT(beautifulSubsets(a2, 1, 1), 1);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(beautifulSubsets(a3, 3, 2), 5);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(beautifulSubsets(a4, 4, 1), 7);

    int a5[] = {4, 2, 5, 9, 10, 3};
    CHECK_EQ_INT(beautifulSubsets(a5, 6, 1), 23);

    puts("2597. The Number of Beautiful Subsets: OK");
    return 0;
}
