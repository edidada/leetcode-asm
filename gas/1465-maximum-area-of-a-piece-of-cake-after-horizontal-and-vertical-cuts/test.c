#include "test_util.h"

int maxArea(int h, int w, int *horizontalCuts, int horizontalCutsSize,
            int *verticalCuts, int verticalCutsSize);

int main(void)
{
    int h1[] = {1, 2, 4}, v1[] = {1, 3};
    CHECK_EQ_INT(maxArea(5, 4, h1, 3, v1, 2), 4);
    int h2[] = {3, 1}, v2[] = {1};
    CHECK_EQ_INT(maxArea(5, 4, h2, 2, v2, 1), 6);
    int h3[] = {3}, v3[] = {3};
    CHECK_EQ_INT(maxArea(5, 4, h3, 1, v3, 1), 9);
    int h4[] = {2}, v4[] = {2};
    CHECK_EQ_INT(maxArea(5, 4, h4, 1, v4, 1), 6);
    puts("1465. Maximum Area of a Piece of Cake: OK");
    return 0;
}
