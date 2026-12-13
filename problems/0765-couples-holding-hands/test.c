#include "leetcode.h"
#include "test_util.h"

int minSwapsCouples(int *row, int rowSize);

int main(void)
{
    int a[] = {0, 2, 1, 3};
    CHECK_EQ_INT(minSwapsCouples(a, 4), 1);

    int b[] = {3, 2, 0, 1};
    CHECK_EQ_INT(minSwapsCouples(b, 4), 0);

    int c[] = {0, 2, 4, 1, 3, 5};
    CHECK_EQ_INT(minSwapsCouples(c, 6), 2);

    int d[] = {5, 4, 2, 6, 3, 1, 0, 7};
    CHECK_EQ_INT(minSwapsCouples(d, 8), 3);

    puts("765. Couples Holding Hands: OK");
    return 0;
}
