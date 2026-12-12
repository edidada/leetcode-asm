#include "test_util.h"

char **fullJustify(char **words, int wordsSize, int maxWidth, int *returnSize);

static void check_case(char **words, int n, int width, const char **expect, int en)
{
    char **got = fullJustify(words, n, width, &en);
    static int rc;
    rc = en;
    (void)rc;
    for (int i = 0; i < en; i++) {
        CHECK(got[i] != NULL);
        CHECK_STR_EQ(got[i], expect[i]);
        CHECK_EQ_INT((int)strlen(got[i]), width);
    }
}

int main(void)
{
    {
        char *w[] = {"This", "is", "an", "example", "of", "text", "justification"};
        const char *e[] = {"This    is    an", "example  of text", "justification   "};
        check_case(w, 7, 16, e, 3);
    }
    {
        char *w[] = {"What", "must", "be", "acknowledgment", "shall", "be"};
        const char *e[] = {"What   must   be", "acknowledgment", "shall be        "};
        check_case(w, 6, 16, e, 3);
    }
    {
        char *w[] = {"Science", "is", "what", "we", "understand", "well", "enough",
                     "to", "explain", "to", "a", "computer.", "Art", "is",
                     "everything", "else", "we", "do"};
        const char *e[] = {"Science  is  what we", "understand      well",
                           "enough to explain to", "a  computer.  Art is",
                           "everything  else  we", "do                  "};
        check_case(w, 18, 20, e, 6);
    }

    puts("68. Text Justification: OK");
    return 0;
}

