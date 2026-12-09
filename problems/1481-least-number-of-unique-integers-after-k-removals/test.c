#include <stdbool.h>
#include "test_util.h"

int findLeastNumOfUniqueInts(int *arr, int arrSize, int k);

int main(void)
{
    int a[] = {5, 5, 4};
    CHECK_EQ_INT(findLeastNumOfUniqueInts(a, 3, 1), 1);

    int b[] = {4, 3, 1, 1, 3, 3, 2};
    CHECK_EQ_INT(findLeastNumOfUniqueInts(b, 7, 3), 2);

    int c[] = {1};
    CHECK_EQ_INT(findLeastNumOfUniqueInts(c, 1, 1), 0);

    int d[] = {1, 2, 3};
    CHECK_EQ_INT(findLeastNumOfUniqueInts(d, 3, 0), 3);

    int e[] = {1, 1, 2, 2, 3};
    CHECK_EQ_INT(findLeastNumOfUniqueInts(e, 5, 2), 2);

    puts("1481. Least Number of Unique Integers after K Removals: OK");
    return 0;
}