#include "test_util.h"

int lenLongestFibSubseq(int *arr, int arrSize);

int main(void)
{
    int a[] = {1, 2, 3, 4, 5, 6, 7, 8};
    CHECK_EQ_INT(lenLongestFibSubseq(a, 8), 5);
    int b[] = {1, 3, 7, 11, 12, 14, 18};
    CHECK_EQ_INT(lenLongestFibSubseq(b, 7), 3);
    int c[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(lenLongestFibSubseq(c, 5), 4);
    int d[] = {2, 4, 7, 8, 10, 12};
    CHECK_EQ_INT(lenLongestFibSubseq(d, 6), 3);
    puts("873. Length of Longest Fibonacci Subsequence: OK");
    return 0;
}