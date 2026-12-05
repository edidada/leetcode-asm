#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkIfExist(int *arr, int arrSize);

int main(void)
{
    int a1[] = {10, 2, 5, 3};
    CHECK(checkIfExist(a1, 4));

    int a2[] = {3, 1, 7, 11};
    CHECK(!checkIfExist(a2, 4));

    int a3[] = {7, 1, 14, 11};
    CHECK(checkIfExist(a3, 4));

    int a4[] = {0, 0};
    CHECK(checkIfExist(a4, 2));

    int a5[] = {0, 1};
    CHECK(!checkIfExist(a5, 2));

    int a6[] = {-2, -4};
    CHECK(checkIfExist(a6, 2));

    int a7[] = {-10, 12, -20, -8, 15};
    CHECK(checkIfExist(a7, 5));

    int a8[] = {1, 3, 5, 7};
    CHECK(!checkIfExist(a8, 4));

    puts("1346. Check If N and Its Double Exist: OK");
    return 0;
}
