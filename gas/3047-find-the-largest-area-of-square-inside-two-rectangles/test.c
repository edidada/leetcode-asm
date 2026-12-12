#include "test_util.h"

long long largestSquareArea(int **bottomLeft, int bottomLeftSize,
                            int *bottomLeftColSize, int **topRight,
                            int topRightSize, int *topRightColSize);

int main(void)
{
    int b1_0[] = {1, 1};
    int b1_1[] = {2, 2};
    int b1_2[] = {3, 1};
    int *bl1[] = {b1_0, b1_1, b1_2};
    int t1_0[] = {3, 3};
    int t1_1[] = {4, 4};
    int t1_2[] = {6, 6};
    int *tr1[] = {t1_0, t1_1, t1_2};
    int c1[] = {2, 2, 2};
    CHECK_EQ_INT(largestSquareArea(bl1, 3, c1, tr1, 3, c1), 1);

    int b2_0[] = {1, 1};
    int b2_1[] = {2, 2};
    int *bl2[] = {b2_0, b2_1};
    int t2_0[] = {3, 3};
    int t2_1[] = {4, 4};
    int *tr2[] = {t2_0, t2_1};
    int c2[] = {2, 2};
    CHECK_EQ_INT(largestSquareArea(bl2, 2, c2, tr2, 2, c2), 1);

    int b3_0[] = {1, 1};
    int b3_1[] = {1, 3};
    int *bl3[] = {b3_0, b3_1};
    int t3_0[] = {3, 3};
    int t3_1[] = {3, 5};
    int *tr3[] = {t3_0, t3_1};
    int c3[] = {2, 2};
    CHECK_EQ_INT(largestSquareArea(bl3, 2, c3, tr3, 2, c3), 0);

    int b4_0[] = {1, 1};
    int *bl4[] = {b4_0};
    int t4_0[] = {3, 3};
    int *tr4[] = {t4_0};
    int c4[] = {2};
    CHECK_EQ_INT(largestSquareArea(bl4, 1, c4, tr4, 1, c4), 0);

    puts("3047. Find the Largest Area of Square Inside Two Rectangles: OK");
    return 0;
}
