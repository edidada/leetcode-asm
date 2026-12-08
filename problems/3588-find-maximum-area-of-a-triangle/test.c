#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxArea(int **coords, int coordsSize, int *coordsColSize);

int main(void)
{
    int p1a[] = {0, 0};
    int p1b[] = {1, 0};
    int p1c[] = {0, 1};
    int *p1[] = {p1a, p1b, p1c};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(maxArea(p1, 3, c1), 1);

    int p2a[] = {0, 0};
    int p2b[] = {1, 1};
    int p2c[] = {2, 2};
    int *p2[] = {p2a, p2b, p2c};
    int c2[] = {2, 2, 2};
    CHECK_EQ_INT(maxArea(p2, 3, c2), -1);

    int p3a[] = {1, 1};
    int p3b[] = {1, 2};
    int p3c[] = {3, 2};
    int p3d[] = {3, 3};
    int *p3[] = {p3a, p3b, p3c, p3d};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxArea(p3, 4, c3), 2);

    int p4a[] = {0, 0};
    int p4b[] = {4, 0};
    int p4c[] = {0, 3};
    int *p4[] = {p4a, p4b, p4c};
    int c4[] = {2, 2, 2};
    CHECK_EQ_INT(maxArea(p4, 3, c4), 12);

    int p5a[] = {-1, -1};
    int p5b[] = {1, -1};
    int p5c[] = {0, 1};
    int *p5[] = {p5a, p5b, p5c};
    int c5[] = {2, 2, 2};
    CHECK_EQ_INT(maxArea(p5, 3, c5), 4);

    int p6a[] = {0, 0};
    int p6b[] = {1, 1};
    int *p6[] = {p6a, p6b};
    int c6[] = {2, 2};
    CHECK_EQ_INT(maxArea(p6, 2, c6), -1);

    int p7a[] = {0, 0};
    int p7b[] = {2, 0};
    int p7c[] = {0, 2};
    int p7d[] = {3, 3};
    int *p7[] = {p7a, p7b, p7c, p7d};
    int c7[] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxArea(p7, 4, c7), 8);

    puts("3588. Find Maximum Area of a Triangle: OK");
    return 0;
}
