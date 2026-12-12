#include <stdbool.h>
#include "test_util.h"

int maxChunksToSorted(int *arr, int arrSize);

int main(void)
{
    int a1[5] = {4,3,2,1,0};
    CHECK_EQ_INT(maxChunksToSorted(a1, 5), 1);

    int a2[4] = {1,0,2,3};
    CHECK_EQ_INT(maxChunksToSorted(a2, 4), 3);

    int a3[5] = {1,0,2,3,4};
    CHECK_EQ_INT(maxChunksToSorted(a3, 5), 4);

    int a4[1] = {0};
    CHECK_EQ_INT(maxChunksToSorted(a4, 1), 1);

    int a5[4] = {0,1,2,3};
    CHECK_EQ_INT(maxChunksToSorted(a5, 4), 4);

    puts("769. Max Chunks To Make Sorted: OK");
    return 0;
}