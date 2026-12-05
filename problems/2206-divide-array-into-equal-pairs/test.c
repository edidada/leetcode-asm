#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool divideArray(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 2, 3, 2, 2, 2};
    CHECK(divideArray(a1, 6));

    int a2[] = {1, 2, 3, 4};
    CHECK(!divideArray(a2, 4));

    int a3[] = {1, 1};
    CHECK(divideArray(a3, 2));

    int a4[] = {1, 1, 2, 2, 3, 3};
    CHECK(divideArray(a4, 6));

    int a5[] = {1, 1, 1, 2};
    CHECK(!divideArray(a5, 4));

    int a6[] = {5, 5, 5, 5, 7, 7};
    CHECK(divideArray(a6, 6));

    puts("2206. Divide Array Into Equal Pairs: OK");
    return 0;
}
