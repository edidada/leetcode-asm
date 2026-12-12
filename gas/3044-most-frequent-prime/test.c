#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int mostFrequentPrime(int **mat, int matSize, int *matColSize);

int main(void)
{
    int r1[] = {1, 1};
    int r2[] = {9, 9};
    int *m1[] = {r1, r2};
    int c1[] = {2, 2};
    CHECK_EQ_INT(mostFrequentPrime(m1, 2, c1), 19);

    int r3[] = {1, 2};
    int r4[] = {3, 4};
    int *m2[] = {r3, r4};
    int c2[] = {2, 2};
    CHECK_EQ_INT(mostFrequentPrime(m2, 2, c2), 43);

    int r5[] = {7};
    int *m3[] = {r5};
    int c3[] = {1};
    CHECK_EQ_INT(mostFrequentPrime(m3, 1, c3), -1);

    int r6[] = {1, 1};
    int *m4[] = {r6};
    int c4[] = {2};
    CHECK_EQ_INT(mostFrequentPrime(m4, 1, c4), 11);

    puts("3044. Most Frequent Prime: OK");
    return 0;
}
