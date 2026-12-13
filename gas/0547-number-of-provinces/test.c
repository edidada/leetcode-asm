#include "test_util.h"

int findCircleNum(int **isConnected, int n, int *isConnectedColSize);

int main(void)
{
    {
        int r0[] = {1, 1, 0};
        int r1[] = {1, 1, 0};
        int r2[] = {0, 0, 1};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        CHECK_EQ_INT(findCircleNum(m, 3, c), 2);
    }
    {
        int r0[] = {1, 0, 0};
        int r1[] = {0, 1, 0};
        int r2[] = {0, 0, 1};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        CHECK_EQ_INT(findCircleNum(m, 3, c), 3);
    }
    {
        int r0[] = {1, 1, 1};
        int r1[] = {1, 1, 1};
        int r2[] = {1, 1, 1};
        int *m[] = {r0, r1, r2};
        int c[] = {3, 3, 3};
        CHECK_EQ_INT(findCircleNum(m, 3, c), 1);
    }

    puts("547. Number of Provinces: OK");
    return 0;
}