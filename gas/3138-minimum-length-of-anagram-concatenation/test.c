#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minAnagramLength(char *s);

int main(void)
{
    CHECK_EQ_INT(minAnagramLength("abba"), 2);
    CHECK_EQ_INT(minAnagramLength("cdef"), 4);
    CHECK_EQ_INT(minAnagramLength("abcabc"), 3);
    CHECK_EQ_INT(minAnagramLength("a"), 1);
    CHECK_EQ_INT(minAnagramLength("aaaa"), 1);

    puts("3138. Minimum Length of Anagram Concatenation: OK");
    return 0;
}
