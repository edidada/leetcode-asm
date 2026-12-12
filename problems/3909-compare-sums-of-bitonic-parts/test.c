#include <stdbool.h>
#include "test_util.h"

int compareBitonicSums(int *nums, int numsSize);

int main(void)
{
    int a[] = {1, 3, 2};
    CHECK_EQ_INT(compareBitonicSums(a, 3), 1);
    int b[] = {1, 2};
    CHECK_EQ_INT(compareBitonicSums(b, 2), 0);
    int c[] = {5, 4, 3};
    CHECK_EQ_INT(compareBitonicSums(c, 3), 1);
    int d[] = {5};
    CHECK_EQ_INT(compareBitonicSums(d, 1), -1);
    int e[] = {3, 3, 1};
    CHECK_EQ_INT(compareBitonicSums(e, 3), 0);

    puts("3909. Compare Sums of Bitonic Parts: OK");
    return 0;
}