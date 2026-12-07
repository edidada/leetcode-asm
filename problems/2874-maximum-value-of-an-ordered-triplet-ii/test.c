#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maximumTripletValueII(int *nums, int numsSize);

int main(void)
{
    int a1[] = {12, 6, 1, 2, 7};
    CHECK_EQ_INT(maximumTripletValueII(a1, 5), 77);

    int a2[] = {1, 10, 3, 4, 19};
    CHECK_EQ_INT(maximumTripletValueII(a2, 5), 133);

    int a3[] = {1, 2, 3};
    CHECK_EQ_INT(maximumTripletValueII(a3, 3), 0);

    int a4[] = {5, 1, 4};
    CHECK_EQ_INT(maximumTripletValueII(a4, 3), 16);

    int a5[] = {1000000, 1, 1000000};
    CHECK_EQ_INT(maximumTripletValueII(a5, 3), 999999000000LL);

    puts("2874. Maximum Value of an Ordered Triplet II: OK");
    return 0;
}
