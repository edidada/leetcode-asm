#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int *findWordsContaining(char **words, int wordsSize, char x, int *returnSize);

static void check_case(char **words, int n, char x, const int *expected, int expected_n)
{
    int return_size = -1;
    int *result = findWordsContaining(words, n, x, &return_size);
    CHECK_EQ_INT(return_size, expected_n);
    CHECK(result != NULL);
    CHECK_INT_ARRAY(result, expected, expected_n);
}

int main(void)
{
    char w1[] = "leet";
    char w2[] = "code";
    char *g1[] = {w1, w2};
    int e1[] = {0, 1};
    check_case(g1, 2, 'e', e1, 2);

    char a1[] = "abc";
    char a2[] = "bcd";
    char a3[] = "aaaa";
    char a4[] = "cbc";
    char *g2[] = {a1, a2, a3, a4};
    int e2[] = {0, 2};
    check_case(g2, 4, 'a', e2, 2);

    int e3[] = {0, 1, 3};
    check_case(g2, 4, 'c', e3, 3);

    check_case(g2, 4, 'z', NULL, 0);

    char b1[] = "xyz";
    char *g3[] = {b1};
    int e4[] = {0};
    check_case(g3, 1, 'x', e4, 1);

    puts("2942. Find Words Containing Character: OK");
    return 0;
}
