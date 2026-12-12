#include "test_util.h"

char **letterCasePermutation(char *s, int *returnSize);

static int cmpstr(const void *a, const void *b)
{
    return strcmp(*(char *const *)a, *(char *const *)b);
}

int main(void)
{
    int n = 0;
    char **r1 = letterCasePermutation("a1b2", &n);
    CHECK_EQ_INT(n, 4);
    qsort(r1, n, sizeof(char *), cmpstr);
    const char *e1[] = {"A1B2", "A1b2", "a1B2", "a1b2"};
    for (int i = 0; i < n; i++) CHECK_STR_EQ(r1[i], e1[i]);

    char **r2 = letterCasePermutation("3z4", &n);
    CHECK_EQ_INT(n, 2);
    qsort(r2, n, sizeof(char *), cmpstr);
    const char *e2[] = {"3Z4", "3z4"};
    for (int i = 0; i < n; i++) CHECK_STR_EQ(r2[i], e2[i]);

    char **r3 = letterCasePermutation("12345", &n);
    CHECK_EQ_INT(n, 1);
    CHECK_STR_EQ(r3[0], "12345");

    puts("784. Letter Case Permutation: OK");
    return 0;
}