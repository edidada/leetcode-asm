#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int b1[] = {3};
    CHECK_EQ_INT(superPow(2, b1, 1), 8);

    int b2[] = {1, 0};
    CHECK_EQ_INT(superPow(2, b2, 2), 1024);

    int b3[] = {4, 3, 3, 8, 5, 2};
    CHECK_EQ_INT(superPow(1, b3, 6), 1);

    int b4[] = {2, 0, 0};
    CHECK_EQ_INT(superPow(2147483647, b4, 3), 1198);

    int b5[] = {0};
    CHECK_EQ_INT(superPow(5, b5, 1), 1);

    int b6[] = {1};
    CHECK_EQ_INT(superPow(1338, b6, 1), 1);

    puts("372. Super Pow: OK");
    return 0;
}