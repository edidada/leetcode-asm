#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool kLengthApart(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 0, 0, 0, 1, 0, 0, 1};
    CHECK(kLengthApart(a1, 8, 2) == true);

    int a2[] = {1, 0, 0, 1, 0, 1};
    CHECK(kLengthApart(a2, 6, 2) == false);

    int a3[] = {1, 1, 1, 1};
    CHECK(kLengthApart(a3, 4, 0) == true);

    int a4[] = {0, 1, 0, 0, 0, 1};
    CHECK(kLengthApart(a4, 6, 3) == true);

    int a5[] = {0, 0, 0};
    CHECK(kLengthApart(a5, 3, 1) == true);

    int a6[] = {1, 0, 0, 1};
    CHECK(kLengthApart(a6, 4, 3) == false);

    puts("1437. Check If All 1's Are at Least Length K Places Away: OK");
    return 0;
}
