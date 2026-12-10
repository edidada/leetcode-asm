#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minDeletions(char *s);

int main(void)
{
    CHECK_EQ_INT(minDeletions("aab"), 0);
    CHECK_EQ_INT(minDeletions("aaabbbcc"), 2);
    CHECK_EQ_INT(minDeletions("ceabaacb"), 2);
    CHECK_EQ_INT(minDeletions("abcabc"), 3);
    CHECK_EQ_INT(minDeletions("a"), 0);
    CHECK_EQ_INT(minDeletions("aaaaabbbbbccccc"), 3);

    puts("1647. Minimum Deletions to Make Character Frequencies Unique: OK");
    return 0;
}
