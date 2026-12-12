#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minimumOperationsDistinct(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumOperationsDistinct(a1, 4), 0);

    int a2[] = {1, 2, 3, 4, 2, 3, 3, 5, 7};
    CHECK_EQ_INT(minimumOperationsDistinct(a2, 9), 2);

    int a3[] = {4, 5, 6, 4, 4};
    CHECK_EQ_INT(minimumOperationsDistinct(a3, 5), 2);

    int a4[] = {6, 7, 8, 9};
    CHECK_EQ_INT(minimumOperationsDistinct(a4, 4), 0);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minimumOperationsDistinct(a5, 4), 1);

    int a6[] = {1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(minimumOperationsDistinct(a6, 6), 2);

    puts("3396. Minimum Number of Operations to Make Elements in Array Distinct: OK");
    return 0;
}
