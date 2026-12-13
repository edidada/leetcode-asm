#include "test_util.h"

char **findRepeatedDnaSequences(char *s, int *returnSize);

int main(void)
{
    {
        int n = -1;
        char **r = findRepeatedDnaSequences("AAAAACCCCCAAAAACCCCCCAAAAAGGGTTT", &n);
        CHECK_EQ_INT(n, 2);
        CHECK_STR_EQ(r[0], "AAAAACCCCC");
        CHECK_STR_EQ(r[1], "CCCCCAAAAA");
    }
    {
        int n = -1;
        char **r = findRepeatedDnaSequences("AAAAAAAAAAA", &n);
        CHECK_EQ_INT(n, 1);
        CHECK_STR_EQ(r[0], "AAAAAAAAAA");
    }
    {
        int n = -1;
        char **r = findRepeatedDnaSequences("ACGT", &n);
        CHECK_EQ_INT(n, 0);
        CHECK(r == NULL);
    }

    puts("187. Repeated DNA Sequences: OK");
    return 0;
}