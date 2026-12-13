#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "test_util.h"

char **updateBoard(char **board, int boardSize, int *boardColSize,
                   int *click, int clickSize, int *returnSize,
                   int **returnColumnSizes);

static char **mkboard(char **rows, int n)
{
    char **b = (char **)malloc(sizeof(char *) * (size_t)n);
    for (int i = 0; i < n; i++) {
        b[i] = (char *)malloc(16);
        strcpy(b[i], rows[i]);
    }
    return b;
}

static void ck(char **rows, int n, int r, int c, const char *want)
{
    char **b = mkboard(rows, n);
    int cols[8];
    for (int i = 0; i < n; i++) {
        cols[i] = (int)strlen(rows[i]);
    }
    int click[2] = {r, c};
    int rc = -1;
    int *ocols = NULL;
    char **got = updateBoard(b, n, cols, click, 2, &rc, &ocols);
    CHECK_EQ_INT(rc, n);
    for (int i = 0; i < n; i++) {
        char exp[16];
        memcpy(exp, want + i * cols[0], (size_t)cols[0]);
        exp[cols[0]] = 0;
        CHECK_STR_EQ(got[i], exp);
    }
}

int main(void)
{
    {
        char *rows[] = {"EEME", "EEEM", "EEEE", "EEEE"};
        ck(rows, 4, 0, 0, "B1E1" "B1E1" "B2E2" "B2E2");
    }
    {
        char *rows[] = {"MM"};
        ck(rows, 1, 0, 0, "XM");
    }
    {
        char *rows[] = {"E"};
        ck(rows, 1, 0, 0, "B");
    }
    puts("529. Minesweeper: OK");
    return 0;
}