#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool primeSubOperation(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 9, 6, 10};
    CHECK(primeSubOperation(a1, 4));

    int a2[] = {6, 8, 11, 12};
    CHECK(primeSubOperation(a2, 4));

    int a3[] = {5, 8, 3};
    CHECK(!primeSubOperation(a3, 3));

    int a4[] = {2, 2};
    CHECK(!primeSubOperation(a4, 2));

    int a5[] = {1};
    CHECK(primeSubOperation(a5, 1));

    puts("2601. Prime Subtraction Operation: OK");
    return 0;
}
