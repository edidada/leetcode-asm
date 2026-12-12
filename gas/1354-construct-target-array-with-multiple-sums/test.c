#include "test_util.h"
#include <stdbool.h>

bool isPossible(int *target, int targetSize);

int main(void)
{
    int a[] = {9, 3, 5};
    CHECK(isPossible(a, 3));
    int b[] = {1, 1, 1, 2};
    CHECK(!isPossible(b, 4));
    int c[] = {8, 5};
    CHECK(isPossible(c, 2));
    int d[] = {1};
    CHECK(isPossible(d, 1));
    int e[] = {2};
    CHECK(!isPossible(e, 1));
    int f[] = {1, 1000000000};
    CHECK(isPossible(f, 2));
    int g[] = {5, 2};
    CHECK(isPossible(g, 2));
    int h[] = {1, 1};
    CHECK(isPossible(h, 2));
    puts("1354. Construct Target Array With Multiple Sums: OK");
    return 0;
}