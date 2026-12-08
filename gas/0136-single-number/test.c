#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {2, 2, 1};
    CHECK_EQ_INT(singleNumber(a1, 3), 1);

    int a2[] = {4, 1, 2, 1, 2};
    CHECK_EQ_INT(singleNumber(a2, 5), 4);

    int a3[] = {1};
    CHECK_EQ_INT(singleNumber(a3, 1), 1);

    int a4[] = {-3, 7, -3};
    CHECK_EQ_INT(singleNumber(a4, 3), 7);

    int a5[] = {-2147483647, 0, 0};
    CHECK_EQ_INT(singleNumber(a5, 3), -2147483647);

    puts("136. Single Number: OK");
    return 0;
}
