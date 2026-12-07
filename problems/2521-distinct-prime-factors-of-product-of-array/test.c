#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int distinctPrimeFactors(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 4, 3, 7, 10, 6};
    CHECK_EQ_INT(distinctPrimeFactors(a1, 6), 4);

    int a2[] = {2, 4, 8, 16};
    CHECK_EQ_INT(distinctPrimeFactors(a2, 4), 1);

    int a3[] = {1};
    CHECK_EQ_INT(distinctPrimeFactors(a3, 1), 0);

    int a4[] = {1000};
    CHECK_EQ_INT(distinctPrimeFactors(a4, 1), 2);

    int a5[] = {30};
    CHECK_EQ_INT(distinctPrimeFactors(a5, 1), 3);

    int a6[] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31};
    CHECK_EQ_INT(distinctPrimeFactors(a6, 11), 11);

    int a7[] = {6, 10, 15};
    CHECK_EQ_INT(distinctPrimeFactors(a7, 3), 3);

    puts("2521. Distinct Prime Factors of Product of Array: OK");
    return 0;
}
