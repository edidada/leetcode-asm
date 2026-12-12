#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxDistinctElements(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 2, 3, 3, 4};
    CHECK_EQ_INT(maxDistinctElements(a1, 6, 2), 6);

    int a2[] = {4, 4, 4, 4};
    CHECK_EQ_INT(maxDistinctElements(a2, 4, 2), 4);

    int a3[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxDistinctElements(a3, 4, 0), 1);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxDistinctElements(a4, 4, 1), 3);

    int a5[] = {3, 3, 3};
    CHECK_EQ_INT(maxDistinctElements(a5, 3, 1), 3);

    int a6[] = {-2, -1, 0};
    CHECK_EQ_INT(maxDistinctElements(a6, 3, 0), 3);

    int a7[] = {5, 1, 5, 1};
    CHECK_EQ_INT(maxDistinctElements(a7, 4, 0), 2);

    puts("3397. Maximum Number of Distinct Elements After Operations: OK");
    return 0;
}
