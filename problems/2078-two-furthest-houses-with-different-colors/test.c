#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxDistance(int *colors, int colorsSize);

int main(void)
{
    int a1[] = {1, 1, 1, 6, 1, 1, 1};
    CHECK_EQ_INT(maxDistance(a1, 7), 3);

    int a2[] = {1, 8, 3, 8, 3};
    CHECK_EQ_INT(maxDistance(a2, 5), 4);

    int a3[] = {0, 1};
    CHECK_EQ_INT(maxDistance(a3, 2), 1);

    int a4[] = {1, 1};
    CHECK_EQ_INT(maxDistance(a4, 2), 0);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(maxDistance(a5, 3), 2);

    int a6[] = {4, 4, 4, 4, 1, 4, 4};
    CHECK_EQ_INT(maxDistance(a6, 7), 4);

    puts("2078. Two Furthest Houses With Different Colors: OK");
    return 0;
}
