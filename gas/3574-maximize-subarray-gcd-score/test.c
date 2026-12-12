#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxGCDScore(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {2, 4};
    CHECK_EQ_INT(maxGCDScore(a1, 2, 1), 8);

    int a2[] = {3, 5, 7};
    CHECK_EQ_INT(maxGCDScore(a2, 3, 2), 14);

    int a3[] = {5, 5, 5};
    CHECK_EQ_INT(maxGCDScore(a3, 3, 1), 15);

    int a4[] = {1, 2, 4, 8};
    CHECK_EQ_INT(maxGCDScore(a4, 4, 2), 16);

    int a5[] = {6, 10, 15};
    CHECK_EQ_INT(maxGCDScore(a5, 3, 1), 30);

    int a6[] = {1};
    CHECK_EQ_INT(maxGCDScore(a6, 1, 1), 2);

    int a7[] = {7};
    CHECK_EQ_INT(maxGCDScore(a7, 1, 1), 14);

    puts("3574. Maximize Subarray GCD Score: OK");
    return 0;
}
