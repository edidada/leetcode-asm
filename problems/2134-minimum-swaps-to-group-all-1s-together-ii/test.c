#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minSwaps(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, 1, 0, 1, 1, 0};
    CHECK_EQ_INT(minSwaps(a1, 6), 1);

    int a2[] = {1, 1, 0, 0, 1};
    CHECK_EQ_INT(minSwaps(a2, 5), 0);

    int a3[] = {0, 0, 0};
    CHECK_EQ_INT(minSwaps(a3, 3), 0);

    int a4[] = {1, 0, 1, 0, 1};
    CHECK_EQ_INT(minSwaps(a4, 5), 1);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(minSwaps(a5, 4), 0);

    int a6[] = {1, 0, 0, 0, 1, 0, 0, 1};
    CHECK_EQ_INT(minSwaps(a6, 8), 1);

    puts("2134. Minimum Swaps to Group All 1's Together II: OK");
    return 0;
}
