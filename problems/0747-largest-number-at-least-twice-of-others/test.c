#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {3, 6, 1, 0};
    CHECK_EQ_INT(dominantIndex(a1, 4), 1);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(dominantIndex(a2, 4), -1);

    int a3[] = {1};
    CHECK_EQ_INT(dominantIndex(a3, 1), 0);

    int a4[] = {1, 0};
    CHECK_EQ_INT(dominantIndex(a4, 2), 0);

    int a5[] = {0, 0, 3, 2};
    CHECK_EQ_INT(dominantIndex(a5, 4), -1);

    puts("747. Largest Number At Least Twice of Others: OK");
    return 0;
}
