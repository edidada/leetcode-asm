#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int minimumDeletions(char *s);

int main(void)
{
    CHECK_EQ_INT(minimumDeletions("aababbab"), 2);
    CHECK_EQ_INT(minimumDeletions("bbaaaaabb"), 2);
    CHECK_EQ_INT(minimumDeletions("aabb"), 0);
    CHECK_EQ_INT(minimumDeletions("ba"), 1);
    CHECK_EQ_INT(minimumDeletions("abab"), 1);
    CHECK_EQ_INT(minimumDeletions("b"), 0);
    CHECK_EQ_INT(minimumDeletions("a"), 0);

    puts("1653. Minimum Deletions to Make String Balanced: OK");
    return 0;
}
