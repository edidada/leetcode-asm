#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minStoneSum(int *piles, int pilesSize, int k);

int main(void)
{
    int a1[] = {5, 4, 9};
    CHECK_EQ_INT(minStoneSum(a1, 3, 2), 12);

    int a2[] = {4, 3, 6, 7};
    CHECK_EQ_INT(minStoneSum(a2, 4, 3), 12);

    int a3[] = {1};
    CHECK_EQ_INT(minStoneSum(a3, 1, 1), 1);

    int a4[] = {2, 2};
    CHECK_EQ_INT(minStoneSum(a4, 2, 2), 2);

    int a5[] = {10};
    CHECK_EQ_INT(minStoneSum(a5, 1, 5), 1);

    int a6[] = {4, 4, 4};
    CHECK_EQ_INT(minStoneSum(a6, 3, 0), 12);

    puts("1962. Remove Stones to Minimize the Total: OK");
    return 0;
}
