#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 3, 1};
    int a2[] = {1, 1, 1};
    int a3[] = {1, 6, 1};
    int a4[] = {9, 10, 7, 7};
    int a5[] = {62, 100, 4};
    CHECK_EQ_INT(smallestDistancePair(a1, 3, 1), 0);
    CHECK_EQ_INT(smallestDistancePair(a2, 3, 2), 0);
    CHECK_EQ_INT(smallestDistancePair(a3, 3, 3), 5);
    CHECK_EQ_INT(smallestDistancePair(a4, 4, 1), 0);
    CHECK_EQ_INT(smallestDistancePair(a5, 3, 2), 58);
    puts("719. Find K-th Smallest Pair Distance: OK");
    return 0;
}