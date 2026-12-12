#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findPermutationDifference(char *s, char *t);

int main(void)
{
    CHECK_EQ_INT(findPermutationDifference("abc", "bac"), 2);
    CHECK_EQ_INT(findPermutationDifference("abcde", "edbac"), 12);
    CHECK_EQ_INT(findPermutationDifference("a", "a"), 0);

    puts("3146. Permutation Difference between Two Strings: OK");
    return 0;
}
