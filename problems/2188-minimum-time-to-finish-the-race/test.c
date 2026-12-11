#include "test_util.h"

int minimumFinishTime(int **tires, int tiresSize, int *tiresColSize,
                      int changeTime, int numLaps);

int main(void)
{
    int t1[2][2] = {{2, 3}, {3, 4}};
    int *p1[2] = {t1[0], t1[1]};
    int c = 2;
    CHECK_EQ_INT(minimumFinishTime(p1, 2, &c, 5, 4), 21);

    int t2[1][2] = {{1, 2}};
    int *p2[1] = {t2[0]};
    CHECK_EQ_INT(minimumFinishTime(p2, 1, &c, 3, 3), 7);

    int t3[3][2] = {{1, 2}, {2, 3}, {3, 4}};
    int *p3[3] = {t3[0], t3[1], t3[2]};
    CHECK_EQ_INT(minimumFinishTime(p3, 3, &c, 6, 5), 16);

    puts("2188. Minimum Time to Finish the Race: OK");
    return 0;
}
