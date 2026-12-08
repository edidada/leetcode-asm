#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxSumTrionic(int *nums, int numsSize);

int main(void)
{
    int a1[] = {0, -2, -1, -3, 0, 2, -1};
    CHECK_EQ_INT(maxSumTrionic(a1, 7), -4);

    int a2[] = {1, 4, 2, 7};
    CHECK_EQ_INT(maxSumTrionic(a2, 4), 14);

    int a3[] = {1, 2, 1, 3};
    CHECK_EQ_INT(maxSumTrionic(a3, 4), 7);

    int a4[] = {3, 4, 3, 4};
    CHECK_EQ_INT(maxSumTrionic(a4, 4), 14);

    int a5[] = {1, 3, 2, 4};
    CHECK_EQ_INT(maxSumTrionic(a5, 4), 10);

    int a6[] = {1, 3, 2, 4, 3, 5};
    CHECK_EQ_INT(maxSumTrionic(a6, 6), 14);

    puts("3640. Trionic Array II: OK");
    return 0;
}
