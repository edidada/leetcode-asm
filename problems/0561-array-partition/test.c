#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 4, 3, 2};
    CHECK_EQ_INT(arrayPairSum(a1, 4), 4);

    int a2[] = {6, 2, 6, 5, 1, 2};
    CHECK_EQ_INT(arrayPairSum(a2, 6), 9);

    int a3[] = {1, 2};
    CHECK_EQ_INT(arrayPairSum(a3, 2), 1);

    int a4[] = {-1, -2, -3, -4};
    CHECK_EQ_INT(arrayPairSum(a4, 4), -6);

    int a5[] = {0, 0, 0, 0};
    CHECK_EQ_INT(arrayPairSum(a5, 4), 0);

    puts("561. Array Partition: OK");
    return 0;
}
