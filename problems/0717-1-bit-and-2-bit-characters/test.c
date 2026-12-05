#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    int a1[] = {1, 0, 0};
    CHECK(isOneBitCharacter(a1, 3));

    int a2[] = {1, 1, 1, 0};
    CHECK(!isOneBitCharacter(a2, 4));

    int a3[] = {0};
    CHECK(isOneBitCharacter(a3, 1));

    int a4[] = {1, 0};
    CHECK(!isOneBitCharacter(a4, 2));

    int a5[] = {0, 0};
    CHECK(isOneBitCharacter(a5, 2));

    puts("717. 1-bit and 2-bit Characters: OK");
    return 0;
}
