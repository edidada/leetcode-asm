#include <stdbool.h>
#include "test_util.h"

int minSwapsCouples(int *row, int rowSize);

int main(void)
{
    int r1[4] = {0, 2, 1, 3};
    CHECK_EQ_INT(minSwapsCouples(r1, 4), 1);

    int r2[4] = {0, 1, 2, 3};
    CHECK_EQ_INT(minSwapsCouples(r2, 4), 0);

    int r3[6] = {0, 2, 4, 1, 3, 5};
    CHECK_EQ_INT(minSwapsCouples(r3, 6), 2);

    int r4[4] = {1, 0, 3, 2};
    CHECK_EQ_INT(minSwapsCouples(r4, 4), 0);

    int r5[8] = {5, 4, 2, 6, 3, 1, 0, 7};
    CHECK_EQ_INT(minSwapsCouples(r5, 8), 2);

    puts("765. Couples Holding Hands: OK");
    return 0;
}