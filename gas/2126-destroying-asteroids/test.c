#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool asteroidsDestroyed(int mass, int *asteroids, int asteroidsSize);

int main(void)
{
    int a1[] = {3, 9, 19, 5, 21};
    CHECK(asteroidsDestroyed(10, a1, 5));

    int a2[] = {4, 9, 23, 4};
    CHECK(!asteroidsDestroyed(5, a2, 4));

    int a3[] = {1};
    CHECK(asteroidsDestroyed(1, a3, 1));

    int a4[] = {2};
    CHECK(!asteroidsDestroyed(1, a4, 1));

    int a5[] = {100000, 100000, 100000};
    CHECK(asteroidsDestroyed(100000, a5, 3));

    puts("2126. Destroying Asteroids: OK");
    return 0;
}
