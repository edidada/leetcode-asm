#include "test_util.h"

int *pathsWithMaxScore(char **board, int boardSize, int *returnSize);

int main(void)
{
    char r1a[] = "E23", r1b[] = "2X2", r1c[] = "12S";
    char *b1[3] = {r1a, r1b, r1c};
    int n1 = 0;
    int *res1 = pathsWithMaxScore(b1, 3, &n1);
    CHECK_EQ_INT(n1, 2);
    CHECK_EQ_INT(res1[0], 7);
    CHECK_EQ_INT(res1[1], 1);

    char r2a[] = "E12", r2b[] = "1X1", r2c[] = "21S";
    char *b2[3] = {r2a, r2b, r2c};
    int n2 = 0;
    int *res2 = pathsWithMaxScore(b2, 3, &n2);
    CHECK_EQ_INT(n2, 2);
    CHECK_EQ_INT(res2[0], 4);
    CHECK_EQ_INT(res2[1], 2);

    char r3a[] = "E11", r3b[] = "XXX", r3c[] = "11S";
    char *b3[3] = {r3a, r3b, r3c};
    int n3 = 0;
    int *res3 = pathsWithMaxScore(b3, 3, &n3);
    CHECK_EQ_INT(n3, 2);
    CHECK_EQ_INT(res3[0], 0);
    CHECK_EQ_INT(res3[1], 0);

    char r4a[] = "ES";
    char *b4[1] = {r4a};
    int n4 = 0;
    int *res4 = pathsWithMaxScore(b4, 1, &n4);
    CHECK_EQ_INT(n4, 2);
    CHECK_EQ_INT(res4[0], 0);
    CHECK_EQ_INT(res4[1], 1);
    puts("1301. Number of Paths with Max Score: OK");
    return 0;
}