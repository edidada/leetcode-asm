#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumLength(int *nums, int numsSize);

int main(void)
{
    int a1[] = {5, 4, 1, 2, 2};
    CHECK_EQ_INT(maximumLength(a1, 5), 3);

    int a2[] = {1, 3, 2, 4};
    CHECK_EQ_INT(maximumLength(a2, 4), 1);

    int a3[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(maximumLength(a3, 5), 5);

    int a4[] = {2, 2, 4, 4, 16};
    CHECK_EQ_INT(maximumLength(a4, 5), 5);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maximumLength(a5, 4), 3);

    int a6[] = {2, 2, 4, 4, 16, 16};
    CHECK_EQ_INT(maximumLength(a6, 6), 5);

    puts("3020. Find the Maximum Number of Elements in Subset: OK");
    return 0;
}
