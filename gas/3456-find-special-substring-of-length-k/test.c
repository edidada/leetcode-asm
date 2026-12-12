#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool hasSpecialSubstring(char *s, int k);

int main(void)
{
    CHECK(hasSpecialSubstring("aaabaaa", 3));
    CHECK(!hasSpecialSubstring("abc", 2));
    CHECK(hasSpecialSubstring("abc", 1));
    CHECK(hasSpecialSubstring("aaaa", 4));
    CHECK(!hasSpecialSubstring("aaaa", 2));
    CHECK(!hasSpecialSubstring("aaaa", 3));
    CHECK(hasSpecialSubstring("a", 1));

    puts("3456. Find Special Substring of Length K: OK");
    return 0;
}
