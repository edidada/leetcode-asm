#include "test_util.h"

int findLengthOfShortestSubarray(int *arr, int arrSize);

int main(void)
{
    int a[] = {1, 2, 3, 10, 4, 2, 3, 5};
    CHECK_EQ_INT(findLengthOfShortestSubarray(a, 8), 3);
    int b[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(findLengthOfShortestSubarray(b, 5), 4);
    int c[] = {1, 2, 3};
    CHECK_EQ_INT(findLengthOfShortestSubarray(c, 3), 0);
    int d[] = {1};
    CHECK_EQ_INT(findLengthOfShortestSubarray(d, 1), 0);
    int e[] = {2, 1, 3};
    CHECK_EQ_INT(findLengthOfShortestSubarray(e, 3), 1);
    puts("1574. Shortest Subarray to be Removed to Make Array Sorted: OK");
    return 0;
}
