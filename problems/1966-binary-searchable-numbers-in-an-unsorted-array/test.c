#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int binarySearchableNumbers(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 1, 3};
    CHECK_EQ_INT(binarySearchableNumbers(a1, 3), 1);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(binarySearchableNumbers(a2, 3), 3);

    int a3[] = {3, 2, 1};
    CHECK_EQ_INT(binarySearchableNumbers(a3, 3), 0);

    int a4[] = {2, 4, 6, 8};
    CHECK_EQ_INT(binarySearchableNumbers(a4, 4), 4);

    int a5[] = {1};
    CHECK_EQ_INT(binarySearchableNumbers(a5, 1), 1);

    int a6[] = {1, 3, 2};
    CHECK_EQ_INT(binarySearchableNumbers(a6, 3), 1);

    int a7[] = {4, 1, 2, 3};
    CHECK_EQ_INT(binarySearchableNumbers(a7, 4), 0);

    puts("1966. Binary Searchable Numbers in an Unsorted Array: OK");
    return 0;
}
