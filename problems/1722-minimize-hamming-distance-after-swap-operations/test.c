#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumHammingDistance(int *source, int sourceSize, int *target,
                           int targetSize, int **allowedSwaps,
                           int allowedSwapsSize, int *allowedSwapsColSize);

int main(void)
{
    int s1[] = {1, 2, 3, 4};
    int t1[] = {2, 1, 4, 5};
    int w1[] = {0, 1};
    int w2[] = {2, 3};
    int *sw1[] = {w1, w2};
    int c1[] = {2, 2};
    CHECK_EQ_INT(minimumHammingDistance(s1, 4, t1, 4, sw1, 2, c1), 1);

    int s2[] = {1, 2, 3, 4};
    int t2[] = {2, 1, 4, 5};
    int *sw2[] = {NULL};
    int c2[] = {2};
    CHECK_EQ_INT(minimumHammingDistance(s2, 4, t2, 4, sw2, 0, c2), 4);

    int s3[] = {1, 2, 3, 4, 5};
    int t3[] = {1, 2, 5, 4, 3};
    int x1[] = {0, 1};
    int x2[] = {1, 2};
    int x3[] = {2, 3};
    int x4[] = {3, 4};
    int *sw3[] = {x1, x2, x3, x4};
    int c3[] = {2, 2, 2, 2};
    CHECK_EQ_INT(minimumHammingDistance(s3, 5, t3, 5, sw3, 4, c3), 0);

    int s4[] = {5, 1, 2, 4, 3};
    int t4[] = {1, 5, 4, 2, 3};
    int y1[] = {0, 4};
    int *sw4[] = {y1};
    int c4[] = {2};
    CHECK_EQ_INT(minimumHammingDistance(s4, 5, t4, 5, sw4, 1, c4), 4);

    puts("1722. Minimize Hamming Distance After Swap Operations: OK");
    return 0;
}
