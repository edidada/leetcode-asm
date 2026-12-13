#include "leetcode.h"
#include "test_util.h"

char **findRelativeRanks(int *score, int scoreSize, int *returnSize);

int main(void)
{
    int a[] = {5, 4, 3, 2, 1};
    int n = 0;
    char **r = findRelativeRanks(a, 5, &n);
    CHECK_EQ_INT(n, 5);
    CHECK_STR_EQ(r[0], "Gold Medal");
    CHECK_STR_EQ(r[1], "Silver Medal");
    CHECK_STR_EQ(r[2], "Bronze Medal");
    CHECK_STR_EQ(r[3], "4");
    CHECK_STR_EQ(r[4], "5");

    int b[] = {10, 3, 8, 9, 4};
    int n2 = 0;
    char **r2 = findRelativeRanks(b, 5, &n2);
    CHECK_STR_EQ(r2[0], "Gold Medal");
    CHECK_STR_EQ(r2[1], "5");
    CHECK_STR_EQ(r2[2], "Bronze Medal");
    CHECK_STR_EQ(r2[3], "Silver Medal");
    CHECK_STR_EQ(r2[4], "4");

    puts("506. Relative Ranks: OK");
    return 0;
}
