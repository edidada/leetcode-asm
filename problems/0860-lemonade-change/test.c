#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {5, 5, 5, 10, 20};
    CHECK(lemonadeChange(a1, 5));

    int a2[] = {5, 5, 10, 10, 20};
    CHECK(!lemonadeChange(a2, 5));

    int a3[] = {5, 5, 5, 20};
    CHECK(lemonadeChange(a3, 4));

    int a4[] = {5, 5, 10};
    CHECK(lemonadeChange(a4, 3));

    int a5[] = {10};
    CHECK(!lemonadeChange(a5, 1));

    int a6[] = {5, 5, 5, 10, 10, 20};
    CHECK(lemonadeChange(a6, 6));

    puts("860. Lemonade Change: OK");
    return 0;
}
