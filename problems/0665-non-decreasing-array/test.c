#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {4, 2, 3};
    CHECK(checkPossibility(a1, 3));

    int a2[] = {4, 2, 1};
    CHECK(!checkPossibility(a2, 3));

    int a3[] = {3, 4, 2, 3};
    CHECK(!checkPossibility(a3, 4));

    int a4[] = {1, 2, 3};
    CHECK(checkPossibility(a4, 3));

    int a5[] = {-1, 4, 2, 3};
    CHECK(checkPossibility(a5, 4));

    int a6[] = {5};
    CHECK(checkPossibility(a6, 1));

    puts("665. Non-decreasing Array: OK");
    return 0;
}
