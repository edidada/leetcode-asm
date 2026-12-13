#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a[] = {2, -1, 1, 2, 2};
    CHECK(circularArrayLoop(a, 5));

    int b[] = {-1, 2};
    CHECK(!circularArrayLoop(b, 2));

    int c[] = {-2, 1, -1, -2, -2};
    CHECK(!circularArrayLoop(c, 5));

    int d[] = {1, 1, 1};
    CHECK(circularArrayLoop(d, 3));

    int e[] = {1, 2, 3, 4, 5};
    CHECK(circularArrayLoop(e, 5));

    int f[] = {-1, -1};
    CHECK(circularArrayLoop(f, 2));

    int g[] = {1};
    CHECK(!circularArrayLoop(g, 1));

    puts("457. Circular Array Loop: OK");
    return 0;
}
