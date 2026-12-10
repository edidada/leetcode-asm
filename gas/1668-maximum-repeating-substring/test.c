#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxRepeating(char *sequence, char *word);

int main(void)
{
    CHECK_EQ_INT(maxRepeating("ababc", "ab"), 2);
    CHECK_EQ_INT(maxRepeating("ababc", "ba"), 1);
    CHECK_EQ_INT(maxRepeating("ababc", "ac"), 0);
    CHECK_EQ_INT(maxRepeating("a", "a"), 1);
    CHECK_EQ_INT(maxRepeating("aaa", "a"), 3);
    CHECK_EQ_INT(maxRepeating("aaa", "aa"), 1);
    CHECK_EQ_INT(maxRepeating("aaaa", "aa"), 2);
    CHECK_EQ_INT(maxRepeating("abcabc", "abc"), 2);
    CHECK_EQ_INT(maxRepeating("abcabcabc", "abc"), 3);
    CHECK_EQ_INT(maxRepeating("ababab", "aba"), 1);
    CHECK_EQ_INT(maxRepeating("aaaaa", "aa"), 2);
    CHECK_EQ_INT(maxRepeating("xyzxyzxyz", "xyz"), 3);
    CHECK_EQ_INT(maxRepeating("abc", "d"), 0);

    puts("1668. Maximum Repeating Substring: OK");
    return 0;
}
