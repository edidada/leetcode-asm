#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minDeletion(char *s, int k);

int main(void)
{
    CHECK_EQ_INT(minDeletion("abc", 2), 1);
    CHECK_EQ_INT(minDeletion("aababbc", 2), 1);
    CHECK_EQ_INT(minDeletion("abc", 3), 0);
    CHECK_EQ_INT(minDeletion("aaaa", 1), 0);
    CHECK_EQ_INT(minDeletion("aaabbbcccd", 3), 1);

    puts("3545. Minimum Deletions for At Most K Distinct Characters: OK");
    return 0;
}
