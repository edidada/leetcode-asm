#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(numberOfArithmeticSlices(a1, 4), 3);

    int a2[] = {1};
    CHECK_EQ_INT(numberOfArithmeticSlices(a2, 1), 0);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(numberOfArithmeticSlices(a3, 3), 1);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(numberOfArithmeticSlices(a4, 5), 6);

    int a5[] = {1, 2, 4, 5};
    CHECK_EQ_INT(numberOfArithmeticSlices(a5, 4), 0);

    int a6[] = {1, 1, 1, 1, 1};
    CHECK_EQ_INT(numberOfArithmeticSlices(a6, 5), 6);

    puts("413. Arithmetic Slices: OK");
    return 0;
}