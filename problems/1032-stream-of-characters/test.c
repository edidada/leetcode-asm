#include <stdbool.h>
#include "test_util.h"

typedef struct StreamChecker StreamChecker;

StreamChecker *streamCheckerCreate(char **words, int wordsSize);
bool streamCheckerQuery(StreamChecker *obj, char letter);
void streamCheckerFree(StreamChecker *obj);

int main(void)
{
    char *w1[3] = {"cd", "f", "kl"};
    StreamChecker *o1 = streamCheckerCreate(w1, 3);
    const char *q1 = "abcdefghijkl";
    int exp1[12] = {0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1};
    int got1[12];
    for (int i = 0; i < 12; ++i)
        got1[i] = streamCheckerQuery(o1, q1[i]) ? 1 : 0;
    CHECK_INT_ARRAY(got1, exp1, 12);
    streamCheckerFree(o1);

    char *w2[3] = {"ab", "ba", "aba"};
    StreamChecker *o2 = streamCheckerCreate(w2, 3);
    const char *q2 = "ab";
    int exp2[2] = {0, 1};
    int got2[2];
    for (int i = 0; i < 2; ++i)
        got2[i] = streamCheckerQuery(o2, q2[i]) ? 1 : 0;
    CHECK_INT_ARRAY(got2, exp2, 2);
    streamCheckerFree(o2);

    char *w3[1] = {"abc"};
    StreamChecker *o3 = streamCheckerCreate(w3, 1);
    const char *q3 = "xabcy";
    int exp3[5] = {0, 0, 0, 1, 0};
    int got3[5];
    for (int i = 0; i < 5; ++i)
        got3[i] = streamCheckerQuery(o3, q3[i]) ? 1 : 0;
    CHECK_INT_ARRAY(got3, exp3, 5);
    streamCheckerFree(o3);
    puts("1032. Stream of Characters: OK");
    return 0;
}