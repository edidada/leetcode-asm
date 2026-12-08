#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minStable(int *nums, int numsSize, int maxC);

int main(void)
{
    int a1[] = {3, 5, 10};
    CHECK_EQ_INT(minStable(a1, 3, 1), 1);

    int a2[] = {2, 6, 8};
    CHECK_EQ_INT(minStable(a2, 3, 2), 1);

    int a3[] = {2, 4, 9, 6};
    CHECK_EQ_INT(minStable(a3, 4, 1), 2);

    int a4[] = {4, 6};
    CHECK_EQ_INT(minStable(a4, 2, 2), 0);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(minStable(a5, 3, 0), 0);

    int a6[] = {6, 10, 15};
    CHECK_EQ_INT(minStable(a6, 3, 0), 2);

    int a7[] = {6, 10, 15};
    CHECK_EQ_INT(minStable(a7, 3, 1), 1);

    int a8[] = {5, 7, 11};
    CHECK_EQ_INT(minStable(a8, 3, 0), 1);

    puts("3605. Minimum Stability Factor of Array: OK");
    return 0;
}
