#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countArrays(int *original, int originalSize, int **bounds,
                int boundsSize, int *boundsColSize);

int main(void)
{
    int o1[] = {1, 2, 3, 4};
    int b10[] = {1, 2};
    int b11[] = {2, 3};
    int b12[] = {3, 4};
    int b13[] = {4, 5};
    int *b1[] = {b10, b11, b12, b13};
    int c1[] = {2, 2, 2, 2};
    CHECK_EQ_INT(countArrays(o1, 4, b1, 4, c1), 2);

    int b20[] = {1, 4};
    int b21[] = {2, 5};
    int b22[] = {3, 6};
    int b23[] = {4, 7};
    int *b2[] = {b20, b21, b22, b23};
    CHECK_EQ_INT(countArrays(o1, 4, b2, 4, c1), 4);

    int o3[] = {5, 5, 5};
    int b30[] = {1, 3};
    int b31[] = {2, 4};
    int b32[] = {3, 5};
    int *b3[] = {b30, b31, b32};
    int c3[] = {2, 2, 2};
    CHECK_EQ_INT(countArrays(o3, 3, b3, 3, c3), 1);

    int o4[] = {1, 3, 5};
    int b40[] = {1, 1};
    int b41[] = {1, 10};
    int b42[] = {10, 10};
    int *b4[] = {b40, b41, b42};
    int c4[] = {2, 2, 2};
    CHECK_EQ_INT(countArrays(o4, 3, b4, 3, c4), 0);

    int o5[] = {2, 4};
    int b50[] = {1, 3};
    int b51[] = {3, 5};
    int *b5[] = {b50, b51};
    int c5[] = {2, 2};
    CHECK_EQ_INT(countArrays(o5, 2, b5, 2, c5), 3);

    puts("3468. Find the Number of Copy Arrays: OK");
    return 0;
}
