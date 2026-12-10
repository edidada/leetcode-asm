#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int stoneGameVI(int *aliceValues, int aliceValuesSize, int *bobValues,
                int bobValuesSize);

int main(void)
{
    int a1[] = {1, 3};
    int b1[] = {2, 1};
    CHECK_EQ_INT(stoneGameVI(a1, 2, b1, 2), 1);

    int a2[] = {1, 2};
    int b2[] = {3, 1};
    CHECK_EQ_INT(stoneGameVI(a2, 2, b2, 2), 0);

    int a3[] = {2, 4, 3};
    int b3[] = {1, 6, 7};
    CHECK_EQ_INT(stoneGameVI(a3, 3, b3, 3), -1);

    int a4[] = {1, 1};
    int b4[] = {1, 1};
    CHECK_EQ_INT(stoneGameVI(a4, 2, b4, 2), 0);

    int a5[] = {7};
    int b5[] = {3};
    CHECK_EQ_INT(stoneGameVI(a5, 1, b5, 1), 1);

    puts("1686. Stone Game VI: OK");
    return 0;
}
