#include "leetcode.h"
#include "test_util.h"

int *asteroidCollision(int *asteroids, int asteroidsSize, int *returnSize);

int main(void)
{
    int a[] = {5, 10, -5};
    int want1[] = {5, 10};
    int n = 0;
    int *r = asteroidCollision(a, 3, &n);
    CHECK_EQ_INT(n, 2);
    CHECK_INT_ARRAY(r, want1, 2);

    int b[] = {8, -8};
    int n2 = 0;
    asteroidCollision(b, 2, &n2);
    CHECK_EQ_INT(n2, 0);

    int c[] = {10, 2, -5};
    int want3[] = {10};
    int n3 = 0;
    int *r3 = asteroidCollision(c, 3, &n3);
    CHECK_EQ_INT(n3, 1);
    CHECK_INT_ARRAY(r3, want3, 1);

    int d[] = {-2, -1, 1, 2};
    int n4 = 0;
    int *r4 = asteroidCollision(d, 4, &n4);
    CHECK_EQ_INT(n4, 4);
    CHECK_INT_ARRAY(r4, d, 4);

    puts("735. Asteroid Collision: OK");
    return 0;
}
