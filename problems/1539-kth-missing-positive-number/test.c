#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findKthPositive(int *arr, int arrSize, int k);

int main(void)
{
    int a1[] = {2, 3, 4, 7, 11};
    CHECK_EQ_INT(findKthPositive(a1, 5, 5), 9);
    CHECK_EQ_INT(findKthPositive(a1, 5, 1), 1);
    CHECK_EQ_INT(findKthPositive(a1, 5, 4), 8);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(findKthPositive(a2, 4, 2), 6);

    int a3[] = {1, 2};
    CHECK_EQ_INT(findKthPositive(a3, 2, 1), 3);
    CHECK_EQ_INT(findKthPositive(a3, 2, 3), 5);

    int a4[] = {5, 6, 7};
    CHECK_EQ_INT(findKthPositive(a4, 3, 1), 1);
    CHECK_EQ_INT(findKthPositive(a4, 3, 5), 8);

    CHECK_EQ_INT(findKthPositive(a2, 0, 1), 1);

    puts("1539. Kth Missing Positive Number: OK");
    return 0;
}
