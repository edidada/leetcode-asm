#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1};
    CHECK_EQ_INT(smallestRangeI(a1, 1, 0), 0);

    int a2[] = {0, 10};
    CHECK_EQ_INT(smallestRangeI(a2, 2, 2), 6);

    int a3[] = {1, 3, 6};
    CHECK_EQ_INT(smallestRangeI(a3, 3, 3), 0);

    int a4[] = {2, 7, 2};
    CHECK_EQ_INT(smallestRangeI(a4, 3, 1), 3);

    int a5[] = {-5, 5};
    CHECK_EQ_INT(smallestRangeI(a5, 2, 1), 8);

    puts("908. Smallest Range I: OK");
    return 0;
}
