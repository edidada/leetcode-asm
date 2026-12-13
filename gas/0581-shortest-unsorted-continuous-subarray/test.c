#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {2, 6, 4, 8, 10, 9, 15};
    CHECK_EQ_INT(findUnsortedSubarray(a, 7), 5);

    int b[] = {1, 2, 3, 4};
    CHECK_EQ_INT(findUnsortedSubarray(b, 4), 0);

    int c[] = {1};
    CHECK_EQ_INT(findUnsortedSubarray(c, 1), 0);

    int d[] = {1, 3, 2, 2, 2};
    CHECK_EQ_INT(findUnsortedSubarray(d, 5), 4);

    int e[] = {2, 1};
    CHECK_EQ_INT(findUnsortedSubarray(e, 2), 2);

    int f[] = {1, 2, 3, 3, 3};
    CHECK_EQ_INT(findUnsortedSubarray(f, 5), 0);

    puts("581. Shortest Unsorted Continuous Subarray: OK");
    return 0;
}
