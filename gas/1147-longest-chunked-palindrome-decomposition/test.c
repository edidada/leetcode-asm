#include "test_util.h"

int longestDecomposition(char *text);

int main(void)
{
    CHECK_EQ_INT(longestDecomposition("ghiabcdefhelloadamhelloabcdefghi"), 7);
    CHECK_EQ_INT(longestDecomposition("merchant"), 1);
    CHECK_EQ_INT(longestDecomposition("antaprezatepzapreanta"), 11);
    CHECK_EQ_INT(longestDecomposition("aaa"), 3);
    CHECK_EQ_INT(longestDecomposition("aaaa"), 4);
    CHECK_EQ_INT(longestDecomposition("ab"), 1);
    puts("1147. Longest Chunked Palindrome Decomposition: OK");
    return 0;
}