#include "test_util.h"

int *filterRestaurants(int **restaurants, int n, int *colSize,
                       int veganFriendly, int maxPrice, int maxDistance, int *returnSize);

int main(void)
{
    int r0[5] = {1, 4, 1, 40, 10};
    int r1[5] = {2, 8, 0, 50, 5};
    int r2[5] = {3, 8, 1, 30, 4};
    int r3[5] = {4, 10, 0, 40, 3};
    int r4[5] = {5, 1, 1, 20, 2};
    int *rows[5] = {r0, r1, r2, r3, r4};
    int cs[5] = {5, 5, 5, 5, 5};

    int n1 = 0;
    int *a = filterRestaurants(rows, 5, cs, 1, 50, 10, &n1);
    CHECK_EQ_INT(n1, 3);
    CHECK_EQ_INT(a[0], 3);
    CHECK_EQ_INT(a[1], 1);
    CHECK_EQ_INT(a[2], 5);

    int n2 = 0;
    int *b = filterRestaurants(rows, 5, cs, 0, 50, 10, &n2);
    CHECK_EQ_INT(n2, 5);
    CHECK_EQ_INT(b[0], 4);
    CHECK_EQ_INT(b[1], 3);
    CHECK_EQ_INT(b[2], 2);
    CHECK_EQ_INT(b[3], 1);
    CHECK_EQ_INT(b[4], 5);

    int n3 = 0;
    int *c = filterRestaurants(rows, 5, cs, 1, 30, 3, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK_EQ_INT(c[0], 5);
    puts("1333. Filter Restaurants by Vegan-Friendly, Price and Distance: OK");
    return 0;
}