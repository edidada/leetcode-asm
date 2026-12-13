#include <stdio.h>
#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int a[] = {3,1,3,6};
    int b[] = {2,1,2,6};
    int c[] = {4,-2,2,-4};
    int d[] = {1,2,4,16,8,8,16,32};
    int e[] = {0,0};
    int f[] = {0,1};
    CHECK(!canReorderDoubled(a, 4));
    CHECK(!canReorderDoubled(b, 4));
    CHECK(canReorderDoubled(c, 4));
    CHECK(canReorderDoubled(d, 8));
    CHECK(canReorderDoubled(e, 2));
    CHECK(!canReorderDoubled(f, 2));
    puts("954. Array of Doubled Pairs: OK");
    return 0;
}