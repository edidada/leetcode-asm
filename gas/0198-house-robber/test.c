#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 3, 1};
    CHECK_EQ_INT(rob(a1, 4), 4);

    int a2[] = {2, 7, 9, 3, 1};
    CHECK_EQ_INT(rob(a2, 5), 12);

    int a3[] = {5};
    CHECK_EQ_INT(rob(a3, 1), 5);

    int a4[] = {2, 1, 1, 2};
    CHECK_EQ_INT(rob(a4, 4), 4);

    int a5[] = {0, 0, 0};
    CHECK_EQ_INT(rob(a5, 3), 0);

    int a6[] = {100, 1, 1, 100};
    CHECK_EQ_INT(rob(a6, 4), 200);

    CHECK_EQ_INT(rob(NULL, 0), 0);

    puts("198. House Robber: OK");
    return 0;
}
