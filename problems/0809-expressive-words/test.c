#include "test_util.h"

int expressiveWords(char *s, char **words, int wordsSize);

int main(void)
{
    char *w1[] = {"hello", "hi", "helo"};
    CHECK_EQ_INT(expressiveWords("heeellooo", w1, 3), 1);
    char *w2[] = {"zzyy", "zy", "zyy"};
    CHECK_EQ_INT(expressiveWords("zzzzzyyyyy", w2, 3), 3);
    char *w3[] = {"abc"};
    CHECK_EQ_INT(expressiveWords("abc", w3, 1), 1);
    char *w4[] = {"abcd"};
    CHECK_EQ_INT(expressiveWords("abc", w4, 1), 0);
    puts("809. Expressive Words: OK");
    return 0;
}