#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxNumOfMarkedIndices(int *nums, int numsSize);

int main(void)
{
    int a[] = {3, 5, 2, 4};
    CHECK_EQ_INT(maxNumOfMarkedIndices(a, 4), 2);

    int b[] = {9, 2, 5, 4};
    CHECK_EQ_INT(maxNumOfMarkedIndices(b, 4), 4);

    int c[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxNumOfMarkedIndices(c, 4), 0);

    int d[] = {1, 2};
    CHECK_EQ_INT(maxNumOfMarkedIndices(d, 2), 2);

    int e[] = {1, 2, 3, 4};
    CHECK_EQ_INT(maxNumOfMarkedIndices(e, 4), 4);

    int f[] = {7};
    CHECK_EQ_INT(maxNumOfMarkedIndices(f, 1), 0);

    puts("2576. Find the Maximum Number of Marked Indices: OK");
    return 0;
}
