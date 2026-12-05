#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool isCircularSentence(char *sentence);

int main(void)
{
    CHECK(isCircularSentence("leetcode exercises sound delightful") == true);
    CHECK(isCircularSentence("eetcode") == true);
    CHECK(isCircularSentence("leetcode") == false);
    CHECK(isCircularSentence("Leetcode eiscool") == false);
    CHECK(isCircularSentence("happy python") == false);
    CHECK(isCircularSentence("a") == true);
    CHECK(isCircularSentence("ab a") == false);
    CHECK(isCircularSentence("abc cba") == true);
    CHECK(isCircularSentence("abcd dcba") == true);
    CHECK(isCircularSentence("a b") == false);

    puts("2490. Circular Sentence: OK");
    return 0;
}
