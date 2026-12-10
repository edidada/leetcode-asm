#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool areSentencesSimilar(char *sentence1, char *sentence2);

int main(void)
{
    char a1[] = "My name is Haley";
    char b1[] = "My Haley";
    CHECK(areSentencesSimilar(a1, b1));

    char a2[] = "of";
    char b2[] = "A lot of words";
    CHECK(!areSentencesSimilar(a2, b2));

    char a3[] = "Eating right now";
    char b3[] = "Eating";
    CHECK(areSentencesSimilar(a3, b3));

    char a4[] = "Luky";
    char b4[] = "Lucccky";
    CHECK(!areSentencesSimilar(a4, b4));

    char a5[] = "a b c";
    char b5[] = "a c";
    CHECK(areSentencesSimilar(a5, b5));

    char a6[] = "a b c";
    char b6[] = "b c";
    CHECK(areSentencesSimilar(a6, b6));

    char a7[] = "a b c";
    char b7[] = "b a";
    CHECK(!areSentencesSimilar(a7, b7));

    char a8[] = "c";
    char b8[] = "c";
    CHECK(areSentencesSimilar(a8, b8));

    puts("1813. Sentence Similarity III: OK");
    return 0;
}
