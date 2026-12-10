#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool checkPartitioning(char *s);

int main(void)
{
    CHECK(checkPartitioning("abcbdd"));
    CHECK(!checkPartitioning("bcbddxy"));
    CHECK(checkPartitioning("abc"));
    CHECK(checkPartitioning("aab"));
    CHECK(checkPartitioning("aaaa"));
    CHECK(!checkPartitioning("ab"));
    CHECK(!checkPartitioning("abcdefg"));

    puts("1745. Palindrome Partitioning IV: OK");
    return 0;
}
