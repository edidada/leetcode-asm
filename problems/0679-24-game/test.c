#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {4, 1, 8, 7};
    int a2[] = {1, 2, 1, 2};
    int a3[] = {3, 3, 8, 8};
    int a4[] = {1, 1, 1, 1};
    int a5[] = {1, 5, 9, 1};
    int a6[] = {3, 3, 3, 3};
    CHECK(judgePoint24(a1, 4) == true);
    CHECK(judgePoint24(a2, 4) == false);
    CHECK(judgePoint24(a3, 4) == true);
    CHECK(judgePoint24(a4, 4) == false);
    CHECK(judgePoint24(a5, 4) == false);
    CHECK(judgePoint24(a6, 4) == true);
    puts("679. 24 Game: OK");
    return 0;
}
