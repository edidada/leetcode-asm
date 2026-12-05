#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 2, 3, 1};
    CHECK_EQ_INT(findShortestSubArray(a1, 5), 2);

    int a2[] = {1, 2, 2, 3, 1, 4, 2};
    CHECK_EQ_INT(findShortestSubArray(a2, 7), 6);

    int a3[] = {1};
    CHECK_EQ_INT(findShortestSubArray(a3, 1), 1);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(findShortestSubArray(a4, 4), 1);

    int a5[] = {2, 1, 1, 2, 2, 3};
    CHECK_EQ_INT(findShortestSubArray(a5, 6), 5);

    puts("697. Degree of an Array: OK");
    return 0;
}
