#include "test_util.h"

int maxEvents(int **events, int eventsSize, int *eventsColSize);
#define M2(a, b) (int[2]){a, b}

int main(void)
{
    int *e1[] = {M2(1, 2), M2(2, 3), M2(3, 4)};
    int c1[3] = {2, 2, 2};
    CHECK_EQ_INT(maxEvents(e1, 3, c1), 3);

    int *e2[] = {M2(1, 2), M2(2, 3), M2(3, 4), M2(1, 2)};
    int c2[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxEvents(e2, 4, c2), 4);

    int *e3[] = {M2(1, 1), M2(1, 2), M2(1, 3), M2(1, 4), M2(1, 5), M2(1, 6), M2(1, 7)};
    int c3[7] = {2, 2, 2, 2, 2, 2, 2};
    CHECK_EQ_INT(maxEvents(e3, 7, c3), 7);

    int *e4[] = {M2(1, 100000)};
    int c4[1] = {2};
    CHECK_EQ_INT(maxEvents(e4, 1, c4), 1);

    int *e5[] = {M2(1, 3), M2(1, 3), M2(1, 3), M2(2, 2)};
    int c5[4] = {2, 2, 2, 2};
    CHECK_EQ_INT(maxEvents(e5, 4, c5), 3);
    puts("1353. Maximum Number of Events That Can Be Attended: OK");
    return 0;
}