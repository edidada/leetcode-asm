#include <stdio.h>
#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char *w1[] = {"i", "love", "leetcode", "i", "love", "coding"};
    char *w2[] = {"the", "day", "is", "sunny", "the", "the", "the", "sunny", "is", "is"};
    char *w3[] = {"a", "b", "c", "a"};
    char *w4[] = {"hello"};

    int n1 = 0, n2 = 0, n3 = 0, n4 = 0;

    char **r1 = topKFrequent(w1, 6, 2, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK_STR_EQ(r1[0], "i");
    CHECK_STR_EQ(r1[1], "love");

    char **r2 = topKFrequent(w2, 10, 4, &n2);
    CHECK_EQ_INT(n2, 4);
    CHECK_STR_EQ(r2[0], "the");
    CHECK_STR_EQ(r2[1], "is");
    CHECK_STR_EQ(r2[2], "sunny");
    CHECK_STR_EQ(r2[3], "day");

    char **r3 = topKFrequent(w3, 4, 2, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_STR_EQ(r3[0], "a");
    CHECK_STR_EQ(r3[1], "b");

    char **r4 = topKFrequent(w4, 1, 1, &n4);
    CHECK_EQ_INT(n4, 1);
    CHECK_STR_EQ(r4[0], "hello");

    puts("692. Top K Frequent Words: OK");
    return 0;
}