#include <stdbool.h>
#include "test_util.h"

int numOfSubarrays(int *arr, int arrSize, int k, int threshold);

int main(void)
{
    int a1[8] = {2, 2, 2, 2, 5, 5, 5, 8};
    CHECK_EQ_INT(numOfSubarrays(a1, 8, 3, 4), 3);

    int a2[10] = {11, 13, 17, 23, 29, 31, 7, 5, 2, 3};
    CHECK_EQ_INT(numOfSubarrays(a2, 10, 3, 5), 6);

    int a3[1] = {5};
    CHECK_EQ_INT(numOfSubarrays(a3, 1, 1, 5), 1);
    CHECK_EQ_INT(numOfSubarrays(a3, 1, 1, 6), 0);

    int a4[4] = {1, 1, 1, 1};
    CHECK_EQ_INT(numOfSubarrays(a4, 4, 2, 1), 3);

    puts("1343. Number of Sub-arrays of Size K and Average Greater than or Equal to Threshold: OK");
    return 0;
}