#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK(!find132pattern(a1, 4));

    int a2[] = {3, 1, 4, 2};
    CHECK(find132pattern(a2, 4));

    int a3[] = {-1, 3, 2, 0};
    CHECK(find132pattern(a3, 4));

    int a4[] = {1, 0, 1, -4, -3};
    CHECK(!find132pattern(a4, 5));

    int a5[] = {3, 5, 0, 3, 4};
    CHECK(find132pattern(a5, 5));

    puts("456. 132 Pattern: OK");
    return 0;
}