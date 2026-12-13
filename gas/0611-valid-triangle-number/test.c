#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {2, 2, 3, 4};
    CHECK_EQ_INT(triangleNumber(a1, 4), 3);

    int a2[] = {4, 2, 3, 4};
    CHECK_EQ_INT(triangleNumber(a2, 4), 4);

    int a3[] = {0, 0, 0};
    CHECK_EQ_INT(triangleNumber(a3, 3), 0);

    int a4[] = {1, 1, 1, 1};
    CHECK_EQ_INT(triangleNumber(a4, 4), 4);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(triangleNumber(a5, 3), 0);

    puts("611. Valid Triangle Number: OK");
    return 0;
}