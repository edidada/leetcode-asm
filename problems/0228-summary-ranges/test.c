#include "leetcode.h"
#include "test_util.h"

char **summaryRanges(int *nums, int numsSize, int *returnSize);

int main(void)
{
    int a[] = {0, 1, 2, 4, 5, 7};
    int n = 0;
    char **r = summaryRanges(a, 6, &n);
    CHECK_EQ_INT(n, 3);
    CHECK_STR_EQ(r[0], "0->2");
    CHECK_STR_EQ(r[1], "4->5");
    CHECK_STR_EQ(r[2], "7");

    int n2 = 99;
    char **r2 = summaryRanges(NULL, 0, &n2);
    CHECK_EQ_INT(n2, 0);

    int b[] = {-1};
    int n3 = 0;
    char **r3 = summaryRanges(b, 1, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK_STR_EQ(r3[0], "-1");

    int c[] = {-2147483647, -2147483647 + 1, 0, 2, 3, 4};
    int n4 = 0;
    char **r4 = summaryRanges(c, 6, &n4);
    CHECK_EQ_INT(n4, 3);
    CHECK_STR_EQ(r4[0], "-2147483647->-2147483646");
    CHECK_STR_EQ(r4[1], "0");
    CHECK_STR_EQ(r4[2], "2->4");

    puts("228. Summary Ranges: OK");
    return 0;
}
