#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxScore(int *nums, int numsSize);

int main(void)
{
    int a[] = {2, -1, 0, 1, -3, 3, -3};
    CHECK_EQ_INT(maxScore(a, 7), 6);

    int b[] = {-2, -3, 0};
    CHECK_EQ_INT(maxScore(b, 3), 0);

    int c[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxScore(c, 4), 4);

    int d[] = {2, -1, 2};
    CHECK_EQ_INT(maxScore(d, 3), 3);

    int e[] = {-1, -2, -3};
    CHECK_EQ_INT(maxScore(e, 3), 0);

    puts("2587. Rearrange Array to Maximize Prefix Score: OK");
    return 0;
}
