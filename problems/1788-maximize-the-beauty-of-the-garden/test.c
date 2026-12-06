#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maximumBeauty(int *flowers, int flowersSize);

int main(void)
{
    int a1[] = {1, 2, 3, 1, 2};
    CHECK_EQ_INT(maximumBeauty(a1, 5), 8);

    int a2[] = {100, 1, 1, -3, 1};
    CHECK_EQ_INT(maximumBeauty(a2, 5), 3);

    int a3[] = {-1, -2, 0, -1};
    CHECK_EQ_INT(maximumBeauty(a3, 4), -2);

    int a4[] = {1, 1};
    CHECK_EQ_INT(maximumBeauty(a4, 2), 2);

    int a5[] = {0, 0};
    CHECK_EQ_INT(maximumBeauty(a5, 2), 0);

    int a6[] = {2, -1, 2};
    CHECK_EQ_INT(maximumBeauty(a6, 3), 4);

    puts("1788. Maximize the Beauty of the Garden: OK");
    return 0;
}
