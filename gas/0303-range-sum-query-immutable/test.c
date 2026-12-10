#include "leetcode.h"
#include "test_util.h"

void buildPrefix(int *nums, int n, int *pref);
int  sumRange(int *pref, int left, int right);

int main(void)
{
    int nums[] = {-2, 0, 3, -5, 2, -1};
    int pref[7];
    buildPrefix(nums, 6, pref);
    CHECK_EQ_INT(sumRange(pref, 0, 2), 1);
    CHECK_EQ_INT(sumRange(pref, 2, 5), -1);
    CHECK_EQ_INT(sumRange(pref, 0, 5), -3);

    int one[] = {5};
    int p1[2];
    buildPrefix(one, 1, p1);
    CHECK_EQ_INT(sumRange(p1, 0, 0), 5);

    puts("303. Range Sum Query - Immutable: OK");
    return 0;
}
