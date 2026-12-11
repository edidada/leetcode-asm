#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isAcronym(char **words, int wordsSize, char *s);

int main(void)
{
    char *w1[] = {"alice", "bob", "charlie"};
    char s1[] = "abc";
    CHECK(isAcronym(w1, 3, s1));

    char *w2[] = {"an", "apple"};
    char s2[] = "a";
    CHECK(!isAcronym(w2, 2, s2));

    char *w3[] = {"never", "gonna", "give", "up", "on", "you"};
    char s3[] = "ngguoy";
    CHECK(isAcronym(w3, 6, s3));

    char *w4[] = {"a", "b"};
    char s4[] = "ab";
    CHECK(isAcronym(w4, 2, s4));

    char *w5[] = {"a", "b"};
    char s5[] = "a";
    CHECK(!isAcronym(w5, 2, s5));

    char *w6[] = {"hello"};
    char s6[] = "h";
    CHECK(isAcronym(w6, 1, s6));

    char *w7[] = {"hello"};
    char s7[] = "x";
    CHECK(!isAcronym(w7, 1, s7));

    char *w8[] = {"ab", "cd"};
    char s8[] = "abcd";
    CHECK(!isAcronym(w8, 2, s8));

    puts("2828. Check if a String Is an Acronym of Words: OK");
    return 0;
}
