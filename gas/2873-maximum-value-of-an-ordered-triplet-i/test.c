#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumTripletValue(int *nums, int numsSize);

int main(void)
{
    int a1[] = {12, 6, 1, 2, 7};
    CHECK_EQ_INT(maximumTripletValue(a1, 5), 77);

    int a2[] = {1, 10, 3, 4, 19};
    CHECK_EQ_INT(maximumTripletValue(a2, 5), 133);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(maximumTripletValue(a3, 3), 0);

    int a4[] = {5, 1, 4};
    CHECK_EQ_INT(maximumTripletValue(a4, 3), 16);

    puts("2873. Maximum Value of an Ordered Triplet I: OK");
    return 0;
}
