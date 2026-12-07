#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumBeauty(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {4, 6, 1, 2};
    CHECK_EQ_INT(maximumBeauty(a1, 4, 2), 3);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maximumBeauty(a2, 4, 10), 4);

    int a3[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maximumBeauty(a3, 5, 0), 1);

    int a4[] = {1, 2, 3, 4, 5, 6, 7};
    CHECK_EQ_INT(maximumBeauty(a4, 7, 2), 5);

    puts("2779. Maximum Beauty of an Array After Applying Operation: OK");
    return 0;
}
