#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int r0[] = {1, 1, 1};
    int r1[] = {1, 0, 1};
    int r2[] = {1, 1, 1};
    int *img[] = {r0, r1, r2};
    int cols[] = {3, 3, 3};

    int size = 0;
    int *cs = 0;
    int **res = imageSmoother(img, 3, cols, &size, &cs);
    int e00 = 0, e11 = 0;
    CHECK_EQ_INT(size, 3);
    CHECK_EQ_INT(cs[0], 3);
    CHECK_EQ_INT(res[0][0], 0);
    CHECK_EQ_INT(res[0][1], 0);
    CHECK_EQ_INT(res[0][2], 0);
    CHECK_EQ_INT(res[1][0], 0);
    CHECK_EQ_INT(res[1][1], 0);
    CHECK_EQ_INT(res[1][2], 0);
    CHECK_EQ_INT(res[2][1], 0);
    (void)e00; (void)e11;

    int a0[] = {2, 3, 4};
    int a1[] = {5, 6, 7};
    int *img2[] = {a0, a1};
    int cols2[] = {3, 3};
    res = imageSmoother(img2, 2, cols2, &size, &cs);
    CHECK_EQ_INT(size, 2);
    CHECK_EQ_INT(cs[1], 3);
    CHECK_EQ_INT(res[0][0], 4);
    CHECK_EQ_INT(res[0][1], 4);
    CHECK_EQ_INT(res[0][2], 5);
    CHECK_EQ_INT(res[1][0], 4);
    CHECK_EQ_INT(res[1][1], 4);
    CHECK_EQ_INT(res[1][2], 5);

    puts("661. Image Smoother: OK");
    return 0;
}