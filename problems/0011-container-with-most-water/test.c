#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 8, 6, 2, 5, 4, 8, 3, 7};
    CHECK_EQ_INT(maxArea(a1, 9), 49);

    int a2[] = {1, 1};
    CHECK_EQ_INT(maxArea(a2, 2), 1);

    int a3[] = {4, 3, 2, 1, 4};
    CHECK_EQ_INT(maxArea(a3, 5), 16);

    int a4[] = {1, 2, 1};
    CHECK_EQ_INT(maxArea(a4, 3), 2);

    int a5[] = {2, 3, 4, 5, 18, 17, 6};
    CHECK_EQ_INT(maxArea(a5, 7), 17);

    puts("11. Container With Most Water: OK");
    return 0;
}
