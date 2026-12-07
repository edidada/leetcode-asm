#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool doesValidArrayExist(int *derived, int derivedSize);

int main(void)
{
    int a1[] = {1, 1, 0};
    CHECK(doesValidArrayExist(a1, 3));

    int a2[] = {1, 1};
    CHECK(doesValidArrayExist(a2, 2));

    int a3[] = {1, 0};
    CHECK(!doesValidArrayExist(a3, 2));

    int a4[] = {0};
    CHECK(doesValidArrayExist(a4, 1));

    int a5[] = {1};
    CHECK(!doesValidArrayExist(a5, 1));

    puts("2683. Neighboring Bitwise XOR: OK");
    return 0;
}
