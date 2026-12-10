#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {2, 1};
    CHECK(!validMountainArray(a1, 2));

    int a2[] = {3, 5, 5};
    CHECK(!validMountainArray(a2, 3));

    int a3[] = {0, 3, 2, 1};
    CHECK(validMountainArray(a3, 4));

    int a4[] = {0, 1, 2, 3, 4, 5};
    CHECK(!validMountainArray(a4, 6));

    int a5[] = {5, 4, 3, 2, 1};
    CHECK(!validMountainArray(a5, 5));

    int a6[] = {1, 3, 5, 4, 2, 0};
    CHECK(validMountainArray(a6, 6));

    puts("941. Valid Mountain Array: OK");
    return 0;
}
