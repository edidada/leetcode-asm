#include "leetcode.h"
#include "test_util.h"

int numFactoredBinaryTrees(int *arr, int arrSize);

int main(void)
{
    int a[] = {2, 4};
    CHECK_EQ_INT(numFactoredBinaryTrees(a, 2), 3);

    int b[] = {2, 4, 5, 10};
    CHECK_EQ_INT(numFactoredBinaryTrees(b, 4), 7);

    int c[] = {18, 31, 2, 4, 9};
    CHECK_EQ_INT(numFactoredBinaryTrees(c, 5), 12);

    puts("823. Binary Trees With Factors: OK");
    return 0;
}