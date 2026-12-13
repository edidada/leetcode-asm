#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {1, 2, 2, 3, 1};
    CHECK_EQ_INT(findShortestSubArray(a, 5), 2);

    int b[] = {1, 2, 2, 3, 1, 4, 2};
    CHECK_EQ_INT(findShortestSubArray(b, 7), 6);

    int c[] = {1};
    CHECK_EQ_INT(findShortestSubArray(c, 1), 1);

    int d[] = {2, 1, 1, 2, 1, 3, 3, 3, 1, 3, 1, 3, 2};
    CHECK_EQ_INT(findShortestSubArray(d, 13), 7);

    puts("697. Degree of an Array: OK");
    return 0;
}
