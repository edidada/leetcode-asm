#include "test_util.h"

int *validSequence(char *word1, char *word2, int *returnSize);

int main(void)
{
    char w1[] = "vbcca";
    char t1[] = "abc";
    int n1 = 0;
    int *r1 = validSequence(w1, t1, &n1);
    int e1[] = {0, 1, 2};
    CHECK_EQ_INT(n1, 3);
    CHECK_INT_ARRAY(r1, e1, 3);

    char w2[] = "bacdc";
    char t2[] = "abc";
    int n2 = 0;
    int *r2 = validSequence(w2, t2, &n2);
    int e2[] = {1, 2, 4};
    CHECK_EQ_INT(n2, 3);
    CHECK_INT_ARRAY(r2, e2, 3);

    char w3[] = "aaaaaa";
    char t3[] = "aaaa";
    int n3 = 0;
    int *r3 = validSequence(w3, t3, &n3);
    int e3[] = {0, 1, 2, 3};
    CHECK_EQ_INT(n3, 4);
    CHECK_INT_ARRAY(r3, e3, 4);

    char w4[] = "abc";
    char t4[] = "ab";
    int n4 = 0;
    int *r4 = validSequence(w4, t4, &n4);
    int e4[] = {0, 1};
    CHECK_EQ_INT(n4, 2);
    CHECK_INT_ARRAY(r4, e4, 2);

    char w5[] = "ab";
    char t5[] = "ba";
    int n5 = 0;
    validSequence(w5, t5, &n5);
    CHECK_EQ_INT(n5, 0);

    puts("3302. Find the Lexicographically Smallest Valid Sequence: OK");
    return 0;
}
