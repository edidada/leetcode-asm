#include <stdbool.h>
#include "test_util.h"

bool exist(char **board, int boardSize, int *boardColSize, char *word);

static void check_case(char **rows, int rn, int cn, const char *word, int expect)
{
    char **board = (char **)malloc(sizeof(char *) * (size_t)rn);
    for (int i = 0; i < rn; i++) {
        board[i] = (char *)malloc((size_t)cn + 1);
        memcpy(board[i], rows[i], (size_t)cn + 1);
    }
    int cols[8];
    for (int i = 0; i < rn; i++) {
        cols[i] = cn;
    }
    char w[32];
    snprintf(w, sizeof(w), "%s", word);

    int got = exist(board, rn, cols, w) ? 1 : 0;
    CHECK_EQ_INT(got, expect);

    for (int i = 0; i < rn; i++) {
        free(board[i]);
    }
    free(board);
}

int main(void)
{
    {
        char *r[] = {"ABCE", "SFCS", "ADEE"};
        check_case(r, 3, 4, "ABCCED", 1);
        check_case(r, 3, 4, "SEE", 1);
        check_case(r, 3, 4, "ABCB", 0);
    }
    {
        char *r[] = {"a"};
        check_case(r, 1, 1, "a", 1);
        check_case(r, 1, 1, "b", 0);
    }
    {
        char *r[] = {"aa"};
        check_case(r, 1, 2, "aaa", 0);
        check_case(r, 1, 2, "aa", 1);
    }
    {
        char *r[] = {"ab", "cd"};
        check_case(r, 2, 2, "abcd", 0);
        check_case(r, 2, 2, "abdc", 1);
        check_case(r, 2, 2, "acdb", 1);
    }

    puts("79. Word Search: OK");
    return 0;
}

