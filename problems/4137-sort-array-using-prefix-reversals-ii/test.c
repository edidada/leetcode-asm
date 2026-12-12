#include "test_util.h"

int sortArray(int *nums, int n, int *pre, int preSize, int *cost, int costSize);

static void run(int *nums, int n, int *pre, int preSize, int *cost, int costSize,
                int expect)
{
    int a[8];
    for (int i = 0; i < n; i++) {
        a[i] = nums[i];
    }
    CHECK_EQ_INT(sortArray(a, n, pre, preSize, cost, costSize), expect);
}

int main(void)
{
    int a1[] = {3, 2, 0, 1};
    int p1[] = {2, 3, 4};
    int c1[] = {2, 3, 7};
    run(a1, 4, p1, 3, c1, 3, 9);

    int a2[] = {2, 1, 0};
    int p2[] = {2, 1};
    int c2[] = {5, 8};
    run(a2, 3, p2, 2, c2, 2, -1);

    int a3[] = {0, 1, 3, 2};
    int p3[] = {2, 3, 4};
    int c3[] = {1, 1, 9};
    run(a3, 4, p3, 3, c3, 3, 12);

    int a4[] = {0, 1, 2};
    int p4[] = {1, 2, 3};
    int c4[] = {5, 5, 5};
    run(a4, 3, p4, 3, c4, 3, 0);

    int a5[] = {1, 0};
    int p5[] = {1};
    int c5[] = {5};
    run(a5, 2, p5, 1, c5, 1, -1);

    int a6[] = {1, 0};
    int p6[] = {2};
    int c6[] = {5};
    run(a6, 2, p6, 1, c6, 1, 5);

    int a7[] = {2, 1, 0};
    int p7[] = {3};
    int c7[] = {4};
    run(a7, 3, p7, 1, c7, 1, 4);

    int a8[] = {0, 2, 1};
    int p8[] = {2};
    int c8[] = {1};
    run(a8, 3, p8, 1, c8, 1, -1);

    int a9[] = {2, 4, 1, 3, 0};
    int p9[] = {1, 3, 5, 4, 2};
    int c9[] = {9, 1, 7, 4, 7};
    run(a9, 5, p9, 5, c9, 5, 20);

    int a10[] = {7, 6, 5, 4, 3, 2, 1, 0};
    int p10[] = {1, 2, 3, 4, 5, 6, 7, 8};
    int c10[] = {3, 1, 4, 1, 5, 9, 2, 6};
    run(a10, 8, p10, 8, c10, 8, 6);

    int a11[] = {5, 4, 3, 2, 1, 0};
    int p11[] = {2, 3, 4, 5, 6};
    int c11[] = {1, 2, 3, 4, 5};
    run(a11, 6, p11, 5, c11, 5, 5);

    int a12[] = {3, 1, 4, 2, 0, 5};
    int p12[] = {2, 4, 6};
    int c12[] = {7, 3, 9};
    run(a12, 6, p12, 3, c12, 3, -1);

    int a13[] = {1};
    int p13[] = {1};
    int c13[] = {100000};
    run(a13, 1, p13, 1, c13, 1, 0);

    puts("4137. Sort Array Using Prefix Reversals II: OK");
    return 0;
}
