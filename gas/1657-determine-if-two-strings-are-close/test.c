#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool closeStrings(char *word1, char *word2);

int main(void)
{
    CHECK(closeStrings("abc", "bca"));
    CHECK(!closeStrings("a", "aa"));
    CHECK(closeStrings("cabbba", "abbccc"));
    CHECK(!closeStrings("cabbba", "aabbss"));
    CHECK(!closeStrings("uau", "ssx"));
    CHECK(!closeStrings("aaabbbbccddeeeeefffff",
                        "aaaaabbcccdddeeeeffff"));

    puts("1657. Determine if Two Strings Are Close: OK");
    return 0;
}
