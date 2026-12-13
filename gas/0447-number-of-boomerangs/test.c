#include "test_util.h"

int numberOfBoomerangs(int **points, int pointsSize, int *pointsColSize);

static int run(int **p, int n)
{
    int c[] = {2, 2, 2, 2, 2};
    return numberOfBoomerangs(p, n, c);
}

int main(void)
{
    {
        int a[] = {0, 0};
        int b[] = {1, 0};
        int c[] = {2, 0};
        int *p[] = {a, b, c};
        CHECK_EQ_INT(run(p, 3), 2);
    }
    {
        int a[] = {1, 1};
        int b[] = {2, 2};
        int c[] = {3, 3};
        int *p[] = {a, b, c};
        CHECK_EQ_INT(run(p, 3), 2);
    }
    {
        int a[] = {1, 1};
        int *p[] = {a};
        int c[] = {2};
        CHECK_EQ_INT(numberOfBoomerangs(p, 1, c), 0);
    }

    puts("447. Number of Boomerangs: OK");
    return 0;
}