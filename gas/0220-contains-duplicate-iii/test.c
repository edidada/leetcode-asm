#include "leetcode.h"
#include "test_util.h"

bool containsNearbyAlmostDuplicate(int *nums, int numsSize, int indexDiff, int valueDiff);

int main(void)
{
    int a[] = {1, 2, 3, 1};
    CHECK(containsNearbyAlmostDuplicate(a, 4, 3, 0));

    int b[] = {1, 0, 1, 1};
    CHECK(containsNearbyAlmostDuplicate(b, 4, 1, 2));

    int c[] = {1, 5, 9, 1, 5, 9};
    CHECK(!containsNearbyAlmostDuplicate(c, 6, 2, 3));

    int d[] = {1, 2};
    CHECK(!containsNearbyAlmostDuplicate(d, 2, 0, 1));

    int e[] = {-1, -1};
    CHECK(containsNearbyAlmostDuplicate(e, 2, 1, 0));

    int f[] = {-2147483648, 2147483647};
    CHECK(!containsNearbyAlmostDuplicate(f, 2, 1, 0));

    puts("220. Contains Duplicate III: OK");
    return 0;
}