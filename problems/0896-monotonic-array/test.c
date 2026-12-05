#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 2, 3};
    CHECK(isMonotonic(a1, 4));

    int a2[] = {6, 5, 4, 4};
    CHECK(isMonotonic(a2, 4));

    int a3[] = {1, 3, 2};
    CHECK(!isMonotonic(a3, 3));

    int a4[] = {1};
    CHECK(isMonotonic(a4, 1));

    int a5[] = {1, 1, 1};
    CHECK(isMonotonic(a5, 3));

    int a6[] = {1, 2, 4, 5};
    CHECK(isMonotonic(a6, 4));

    puts("896. Monotonic Array: OK");
    return 0;
}
