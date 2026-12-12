#include <stdbool.h>
#include "test_util.h"

int *bestTower(int **towers, int towersSize, int *towersColSize, int *center, int centerSize, int radius, int *returnSize);

int main(void)
{
    int t1[] = {1, 2, 5};
    int t2[] = {2, 1, 7};
    int *tw1[] = {t1, t2};
    int cols1[] = {3, 3};
    int c1[] = {0, 0};
    int n1 = 0;
    int *r1 = bestTower(tw1, 2, cols1, c1, 2, 3, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK_EQ_INT(r1[0], 2);
    CHECK_EQ_INT(r1[1], 1);

    int n2 = 0;
    int *r2 = bestTower(tw1, 2, cols1, c1, 2, 1, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK_EQ_INT(r2[0], -1);
    CHECK_EQ_INT(r2[1], -1);

    int t3[] = {0, 0, 4};
    int t4[] = {1, 0, 4};
    int *tw2[] = {t3, t4};
    int cols2[] = {3, 3};
    int c2[] = {0, 0};
    int n3 = 0;
    int *r3 = bestTower(tw2, 2, cols2, c2, 2, 5, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_EQ_INT(r3[0], 0);
    CHECK_EQ_INT(r3[1], 0);

    puts("3809. Best Reachable Tower: OK");
    return 0;
}