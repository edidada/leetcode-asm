#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int subarraySum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 4, 2, 5, 3};
    CHECK_EQ_INT(subarraySum(a1, 5), 110);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(subarraySum(a2, 3), 20);

    int a3[] = {1};
    CHECK_EQ_INT(subarraySum(a3, 1), 1);

    int a4[] = {2, 2, 2};
    CHECK_EQ_INT(subarraySum(a4, 3), 20);

    int a5[] = {5, 1, 2};
    CHECK_EQ_INT(subarraySum(a5, 3), 25);

    puts("3427. Sum of Variable Length Subarrays: OK");
    return 0;
}
