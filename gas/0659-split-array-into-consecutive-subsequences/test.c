#include <stdio.h>
#include <stdbool.h>
#include "leetcode.h"
#include "test_util.h"

int main(void) {
    int a1[] = {1, 2, 3, 3, 4, 5};
    int a2[] = {1, 2, 3, 3, 4, 4, 5, 5};
    int a3[] = {1, 2, 3, 4, 4, 5};
    int a4[] = {-1000, -1000, -1000, 1000, 1000, 1000, 0, 0, 0};
    int a5[] = {1, 2, 3};
    int a6[] = {1, 2};
    CHECK(isPossible(a1, 6));
    CHECK(isPossible(a2, 8));
    CHECK(!isPossible(a3, 6));
    CHECK(!isPossible(a4, 9));
    CHECK(isPossible(a5, 3));
    CHECK(!isPossible(a6, 2));
    puts("659. Split Array into Consecutive Subsequences: OK");
    return 0;
}