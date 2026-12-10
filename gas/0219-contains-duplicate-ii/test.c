#include <stdbool.h>
#include "test_util.h"

bool containsNearbyDuplicate(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 1};
    CHECK(containsNearbyDuplicate(a1, 4, 3));

    int a2[] = {1, 0, 1, 1};
    CHECK(containsNearbyDuplicate(a2, 4, 1));

    int a3[] = {1, 2, 3, 1, 2, 3};
    CHECK(!containsNearbyDuplicate(a3, 6, 2));

    int a4[] = {1};
    CHECK(!containsNearbyDuplicate(a4, 1, 0));

    puts("219. Contains Duplicate II: OK");
    return 0;
}
