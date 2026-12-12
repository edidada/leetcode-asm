#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minMoves(char **classroom, int classroomSize, int *classroomColSize, int energy);

int main(void)
{
    char *g1[] = {"S..", "...", "..L"};
    int c1[] = {3, 3, 3};
    CHECK_EQ_INT(minMoves(g1, 3, c1, 4), 4);

    char *g2[] = {"SXL"};
    int c2[] = {3};
    CHECK_EQ_INT(minMoves(g2, 1, c2, 5), -1);

    char *g3[] = {"S.L"};
    int c3[] = {3};
    CHECK_EQ_INT(minMoves(g3, 1, c3, 1), -1);

    char *g4[] = {"SRL"};
    int c4[] = {3};
    CHECK_EQ_INT(minMoves(g4, 1, c4, 1), 2);

    char *g5[] = {"SL"};
    int c5[] = {2};
    CHECK_EQ_INT(minMoves(g5, 1, c5, 1), 1);

    char *g6[] = {"S..L"};
    int c6[] = {4};
    CHECK_EQ_INT(minMoves(g6, 1, c6, 5), 3);

    char *g7[] = {"S", ".", "L"};
    int c7[] = {1, 1, 1};
    CHECK_EQ_INT(minMoves(g7, 3, c7, 2), 2);

    puts("3568. Minimum Moves to Clean the Classroom: OK");
    return 0;
}
