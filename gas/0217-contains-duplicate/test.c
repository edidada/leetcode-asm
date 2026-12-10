#include <stdbool.h>
#include "test_util.h"

bool containsDuplicate(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 1};
    CHECK(containsDuplicate(a1, 4));

    int a2[] = {1, 2, 3, 4};
    CHECK(!containsDuplicate(a2, 4));

    int a3[] = {1, 1, 1, 3, 3, 4, 3, 2, 4, 2};
    CHECK(containsDuplicate(a3, 10));

    int a4[] = {7};
    CHECK(!containsDuplicate(a4, 1));

    int a5[] = {-1000000000, 1000000000, 0, -1000000000};
    CHECK(containsDuplicate(a5, 4));

    puts("217. Contains Duplicate: OK");
    return 0;
}
