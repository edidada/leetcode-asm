#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkPrimeFrequency(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 2, 3, 3, 3};
    CHECK(checkPrimeFrequency(a1, 6));

    int a2[] = {2, 2, 2, 2};
    CHECK(!checkPrimeFrequency(a2, 4));

    int a3[] = {5, 5};
    CHECK(checkPrimeFrequency(a3, 2));

    int a4[] = {7};
    CHECK(!checkPrimeFrequency(a4, 1));

    int a5[] = {1, 1, 1, 1, 2, 2, 3, 3, 3};
    CHECK(checkPrimeFrequency(a5, 9));

    puts("3591. Check if Any Element Has Prime Frequency: OK");
    return 0;
}
