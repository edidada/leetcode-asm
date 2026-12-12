#include "test_util.h"

int minImpossibleOR(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1};
    CHECK_EQ_INT(minImpossibleOR(a1, 2), 4);

    int a2[] = {5, 3, 2};
    CHECK_EQ_INT(minImpossibleOR(a2, 3), 1);

    int a3[] = {1, 2, 4, 8};
    CHECK_EQ_INT(minImpossibleOR(a3, 4), 16);

    puts("2568. Minimum Impossible OR: OK");
    return 0;
}
