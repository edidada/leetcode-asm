#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

long long makeSubKSumEqual(int *arr, int arrSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3, 4};
    CHECK_EQ_INT(makeSubKSumEqual(a1, 4, 2), 4);

    int a2[] = {2, 5, 5, 7};
    CHECK_EQ_INT(makeSubKSumEqual(a2, 4, 3), 5);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(makeSubKSumEqual(a3, 4, 4), 0);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(makeSubKSumEqual(a4, 3, 1), 2);

    int a5[] = {5, 5, 5, 5, 5, 5};
    CHECK_EQ_INT(makeSubKSumEqual(a5, 6, 2), 0);

    int a6[] = {1, 9};
    CHECK_EQ_INT(makeSubKSumEqual(a6, 2, 2), 0);

    puts("2607. Make K-Subarray Sums Equal: OK");
    return 0;
}
