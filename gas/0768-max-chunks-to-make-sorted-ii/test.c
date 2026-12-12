#include <stdbool.h>
#include "test_util.h"

int maxChunksToSorted(int *arr, int arrSize);

int main(void)
{
    int a1[5] = {5,4,3,2,1};
    CHECK_EQ_INT(maxChunksToSorted(a1, 5), 1);

    int a2[5] = {2,1,3,4,4};
    CHECK_EQ_INT(maxChunksToSorted(a2, 5), 4);

    int a3[5] = {1,0,2,3,4};
    CHECK_EQ_INT(maxChunksToSorted(a3, 5), 4);

    int a4[6] = {4,2,2,1,0,0};
    CHECK_EQ_INT(maxChunksToSorted(a4, 6), 1);

    int a5[1] = {1};
    CHECK_EQ_INT(maxChunksToSorted(a5, 1), 1);

    puts("768. Max Chunks To Make Sorted II: OK");
    return 0;
}