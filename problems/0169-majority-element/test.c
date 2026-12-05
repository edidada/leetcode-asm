#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {3, 2, 3};
    CHECK_EQ_INT(majorityElement(a1, 3), 3);

    int a2[] = {2, 2, 1, 1, 1, 2, 2};
    CHECK_EQ_INT(majorityElement(a2, 7), 2);

    int a3[] = {1};
    CHECK_EQ_INT(majorityElement(a3, 1), 1);

    int a4[] = {6, 5, 5};
    CHECK_EQ_INT(majorityElement(a4, 3), 5);

    int a5[] = {-1, -1, 2};
    CHECK_EQ_INT(majorityElement(a5, 3), -1);

    puts("169. Majority Element: OK");
    return 0;
}
