#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {3, 2, 1};
    CHECK_EQ_INT(thirdMax(a1, 3), 1);

    int a2[] = {1, 2};
    CHECK_EQ_INT(thirdMax(a2, 2), 2);

    int a3[] = {2, 2, 3, 1};
    CHECK_EQ_INT(thirdMax(a3, 4), 1);

    int a4[] = {1, 1, 1};
    CHECK_EQ_INT(thirdMax(a4, 3), 1);

    int a5[] = {-1, 2, 3, 4};
    CHECK_EQ_INT(thirdMax(a5, 4), 2);

    int a6[] = {-2147483648, -2147483648, 0, 1};
    CHECK_EQ_INT(thirdMax(a6, 4), -2147483648);

    int a7[] = {5, 2, 2};
    CHECK_EQ_INT(thirdMax(a7, 3), 5);

    puts("414. Third Maximum Number: OK");
    return 0;
}
