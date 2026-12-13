#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "test_util.h"

char **updateBoard(char **board, int boardSize, int *boardColSize,
                   int *click, int clickSize, int *returnSize,
                   int **returnColumnSizes);

static void ck(char **cells, int n, int *click, const char *expect)
{
    char **b = (char **)malloc(sizeof(char *) * (size_t)n);
    for (int i = 0; i < n; i++) {
        b[i] = (char *)malloc(8);
        strcpy(b[i], cells[i]);
    }
    int cols[8] = {4, 4, 4, 4, 4, 4, 4, 4};
    int rc = -1, *ocols = NULL;
    char **got = updateBoard(b, n, cols, click, 2, &rc, &ocols);
    CHECK_EQ_INT(rc, n);
    for (int i = 0; i < n; i++) {
        CHECK_STR_EQ(got[i], expect + i * 4);
    }
    for (int i = 0; i < n; i++) {
        free(b[i]);
    }
    free(b);
}

int main(void)
{
    {
        char *b[] = {"EXXXX", "EEEEE"};
        int click[] = {3, 0};
        ck(b, 2, click, "B1E1B1B1E1B1B1");
        for (int i = 0; i < 2; i++) {
            free(b[i]);
        }
    }
    {
        char *b[] = {"EEME", "EEEM", "EEEE", "EEEE"};
        int click[] = {0, 0};
        char *want[] = {"B1E1", "B1E1", "B2E2", "B2E2"};
        (void)want;
        char **cells = (char **)malloc(sizeof(char *) * 4);
        for (int i = 0; i < 4; i++) {
            cells[i] = (char *)malloc(8);
            strcpy(cells[i], b[i]);
        }
        int cols[4] = {4, 4, 4, 4};
        int rc = -1, *ocols = NULL;
        int click2[] = {0, 0};
        char **got = updateBoard(cells, 4, cols, click2, 2, &rc, &ocols);
        CHECK_EQ_INT(rc, 4);
        CHECK_STR_EQ(got[0], "B1E1");
        CHECK_STR_EQ(got[1], "B1E1");
        CHECK_STR_EQ(got[2], "B2E2");
        CHECK_STR_EQ(got[3], "B2E2");
        for (int i = 0; i < 4; i++) {
            free(cells[i]);
        }
        free(cells);
    }
    {
        char *cells = (char *)malloc(8);
        strcpy(cells, "MM");
        char **b = (char **)malloc(sizeof(char *) * 1);
        b[0] = cells;
        int cols[1] = {2};
        int click[] = {0, 0};
        int rc = -1, *ocols = NULL;
        char **got = updateBoard(b, 1, cols, click, 2, &rc, &ocols);
        CHECK_EQ_INT(rc, 1);
        CHECK_STR_EQ(got[0], "XM");
        free(cells);
        free(b);
    }
    puts("529. Minesweeper: OK");
    return 0;
}