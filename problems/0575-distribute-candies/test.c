#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 1, 2, 2, 3, 3};
    CHECK_EQ_INT(distributeCandies(a1, 6), 3);

    int a2[] = {1, 1, 2, 3};
    CHECK_EQ_INT(distributeCandies(a2, 4), 2);

    int a3[] = {6, 6, 6, 6};
    CHECK_EQ_INT(distributeCandies(a3, 4), 1);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(distributeCandies(a4, 4), 2);

    int a5[] = {-100000, 100000, 0, 0};
    CHECK_EQ_INT(distributeCandies(a5, 4), 2);

    puts("575. Distribute Candies: OK");
    return 0;
}
