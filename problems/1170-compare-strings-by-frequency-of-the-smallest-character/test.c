#include "test_util.h"

int *numSmallerByFrequency(char **queries, int qn, char **words, int wn, int *returnSize);

int main(void)
{
    char *q1[4] = {"cbd"};
    char *w1[2] = {"zaaaz"};
    int n1 = 0;
    int *r1 = numSmallerByFrequency(q1, 1, w1, 1, &n1);
    CHECK_EQ_INT(n1, 1);
    CHECK_EQ_INT(r1[0], 1);

    char *q2[4] = {"bbb", "cc"};
    char *w2[4] = {"a", "aa", "aaa", "aaaa"};
    int n2 = 0;
    int *r2 = numSmallerByFrequency(q2, 2, w2, 4, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK_EQ_INT(r2[0], 1);
    CHECK_EQ_INT(r2[1], 2);

    char *q3[4] = {"a", "aa", "aaa", "aaaa"};
    char *w3[1] = {"a"};
    int n3 = 0;
    int *r3 = numSmallerByFrequency(q3, 4, w3, 1, &n3);
    CHECK_EQ_INT(n3, 4);
    CHECK_EQ_INT(r3[0], 0);
    CHECK_EQ_INT(r3[1], 0);
    CHECK_EQ_INT(r3[2], 0);
    CHECK_EQ_INT(r3[3], 0);
    puts("1170. Compare Strings by Frequency of the Smallest Character: OK");
    return 0;
}