#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "codeleet";
    int ia[] = {4, 5, 6, 7, 0, 2, 1, 3};
    CHECK_STR_EQ(restoreString(a, ia, 8), "leetcode");

    char b[] = "abc";
    int ib[] = {0, 1, 2};
    CHECK_STR_EQ(restoreString(b, ib, 3), "abc");

    char c[] = "a";
    int ic[] = {0};
    CHECK_STR_EQ(restoreString(c, ic, 1), "a");

    char d[] = "dcba";
    int id[] = {3, 2, 1, 0};
    CHECK_STR_EQ(restoreString(d, id, 4), "abcd");

    puts("1528. Shuffle String: OK");
    return 0;
}
