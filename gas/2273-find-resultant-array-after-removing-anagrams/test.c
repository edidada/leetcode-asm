#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char **removeAnagrams(char **words, int wordsSize, int *returnSize);

static void check_words(char **got, int got_size, char **want, int want_size)
{
    CHECK_EQ_INT(got_size, want_size);
    for (int i = 0; i < want_size; ++i) {
        CHECK_STR_EQ(got[i], want[i]);
    }
}

int main(void)
{
    char *w1[] = {(char *)"abba", (char *)"baba", (char *)"bbaa",
                  (char *)"cd", (char *)"cd"};
    char *e1[] = {(char *)"abba", (char *)"cd"};
    int n1 = 0;
    char **r1 = removeAnagrams(w1, 5, &n1);
    check_words(r1, n1, e1, 2);

    char *w2[] = {(char *)"a", (char *)"b", (char *)"c",
                  (char *)"d", (char *)"e"};
    int n2 = 0;
    char **r2 = removeAnagrams(w2, 5, &n2);
    check_words(r2, n2, w2, 5);

    char *w3[] = {(char *)"a", (char *)"b", (char *)"a"};
    int n3 = 0;
    char **r3 = removeAnagrams(w3, 3, &n3);
    check_words(r3, n3, w3, 3);

    char *w4[] = {(char *)"ab", (char *)"ba", (char *)"cd",
                  (char *)"dc", (char *)"ef"};
    char *e4[] = {(char *)"ab", (char *)"cd", (char *)"ef"};
    int n4 = 0;
    char **r4 = removeAnagrams(w4, 5, &n4);
    check_words(r4, n4, e4, 3);

    puts("2273. Find Resultant Array After Removing Anagrams: OK");
    return 0;
}
