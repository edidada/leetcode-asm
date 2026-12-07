#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool areSimilar(int **mat, int matSize, int *matColSize, int k);

int main(void)
{
    int r1[] = {1, 2, 3};
    int r2[] = {4, 5, 6};
    int r3[] = {7, 8, 9};
    int *m1[] = {r1, r2, r3};
    int c1[] = {3, 3, 3};
    CHECK(!areSimilar(m1, 3, c1, 1));

    int a1[] = {1, 2, 1, 2};
    int a2[] = {5, 5, 5, 5};
    int a3[] = {6, 3, 6, 3};
    int *m2[] = {a1, a2, a3};
    int c2[] = {4, 4, 4};
    CHECK(areSimilar(m2, 3, c2, 2));
    CHECK(areSimilar(m2, 3, c2, 4));

    int b1[] = {2, 2};
    int b2[] = {2, 2};
    int *m3[] = {b1, b2};
    int c3[] = {2, 2};
    CHECK(areSimilar(m3, 2, c3, 1));

    int d1[] = {1, 2};
    int d2[] = {2, 1};
    int *m4[] = {d1, d2};
    int c4[] = {2, 2};
    CHECK(!areSimilar(m4, 2, c4, 1));

    puts("2946. Matrix Similarity After Cyclic Shifts: OK");
    return 0;
}
