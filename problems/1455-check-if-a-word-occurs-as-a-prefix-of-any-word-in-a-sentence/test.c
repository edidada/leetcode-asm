#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int isPrefixOfWord(char *sentence, char *searchWord);

int main(void)
{
    CHECK_EQ_INT(isPrefixOfWord("i love eating burger", "burg"), 4);
    CHECK_EQ_INT(isPrefixOfWord("this problem is an easy problem", "pro"), 2);
    CHECK_EQ_INT(isPrefixOfWord("i am tired", "you"), -1);
    CHECK_EQ_INT(isPrefixOfWord("a aa aaa", "aa"), 2);
    CHECK_EQ_INT(isPrefixOfWord("hello", "he"), 1);
    CHECK_EQ_INT(isPrefixOfWord("hello", "lo"), -1);
    CHECK_EQ_INT(isPrefixOfWord("hello", "hello"), 1);
    CHECK_EQ_INT(isPrefixOfWord("hello", "helloworld"), -1);
    CHECK_EQ_INT(isPrefixOfWord("i love eating burger", "i"), 1);
    CHECK_EQ_INT(isPrefixOfWord("i love eating burger", "eat"), 3);

    puts("1455. Check If a Word Occurs As a Prefix of Any Word in a Sentence: OK");
    return 0;
}
