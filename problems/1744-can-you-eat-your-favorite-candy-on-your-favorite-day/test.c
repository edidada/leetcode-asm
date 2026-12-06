#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canEat(int *candiesCount, int candiesCountSize, int **queries,
            int queriesSize, int *queriesColSize);

int main(void)
{
    int c1[] = {7, 4, 5, 3, 8};
    int q1[] = {0, 2, 2};
    int *qs1[] = {q1};
    int qc1[] = {3};
    CHECK(canEat(c1, 5, qs1, 1, qc1));

    int q2[] = {4, 2, 4};
    int *qs2[] = {q2};
    int qc2[] = {3};
    CHECK(!canEat(c1, 5, qs2, 1, qc2));

    int q3[] = {2, 13, 1000000000};
    int *qs3[] = {q3};
    int qc3[] = {3};
    CHECK(canEat(c1, 5, qs3, 1, qc3));

    int c2[] = {5, 2, 6, 4, 1};
    int r1[] = {3, 1, 2};
    int *qs4[] = {r1};
    int qc4[] = {3};
    CHECK(!canEat(c2, 5, qs4, 1, qc4));

    int c3[] = {1};
    int s1[] = {0, 0, 1};
    int *qs5[] = {s1};
    int qc5[] = {3};
    CHECK(canEat(c3, 1, qs5, 1, qc5));

    int s2[] = {0, 1, 1};
    int *qs6[] = {s2};
    int qc6[] = {3};
    CHECK(!canEat(c3, 1, qs6, 1, qc6));

    int s3[] = {0, 0, 1000000000};
    int *qs7[] = {s3};
    int qc7[] = {3};
    CHECK(canEat(c3, 1, qs7, 1, qc7));

    puts("1744. Can You Eat Your Favorite Candy on Your Favorite Day?: OK");
    return 0;
}
