#include "leetcode.h"
#include "test_util.h"

int maximumGap(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 6, 9, 1};
    CHECK_EQ_INT(maximumGap(a, 4), 3);

    int b[] = {10};
    CHECK_EQ_INT(maximumGap(b, 1), 0);

    int c[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maximumGap(c, 4), 0);

    int d[] = {1, 10000000};
    CHECK_EQ_INT(maximumGap(d, 2), 9999999);

    int e[] = {15252, 16764, 27963, 7817, 26155, 20757, 8008, 12979, 19450, 3780, 12969, 2790};
    CHECK_EQ_INT(maximumGap(e, 12), 5398);

    puts("164. Maximum Gap: OK");
    return 0;
}