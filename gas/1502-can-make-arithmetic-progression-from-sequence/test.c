#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool canMakeArithmeticProgression(int *arr, int arrSize);

int main(void)
{
    int a1[] = {3, 5, 1};
    CHECK(canMakeArithmeticProgression(a1, 3));

    int a2[] = {1, 2, 4};
    CHECK(!canMakeArithmeticProgression(a2, 3));

    int a3[] = {1, 3, 5, 7};
    CHECK(canMakeArithmeticProgression(a3, 4));

    int a4[] = {2, 4, 6};
    CHECK(canMakeArithmeticProgression(a4, 3));

    int a5[] = {1, 1, 1};
    CHECK(canMakeArithmeticProgression(a5, 3));

    int a6[] = {5};
    CHECK(canMakeArithmeticProgression(a6, 1));

    puts("1502. Can Make Arithmetic Progression From Sequence: OK");
    return 0;
}
