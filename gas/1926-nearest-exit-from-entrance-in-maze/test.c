#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int nearestExit(char **maze, int mazeSize, int *mazeColSize,
                int *entrance, int entranceSize);

int main(void)
{
    char r1a[] = "++.+";
    char r1b[] = "...+";
    char r1c[] = "+++.";
    char *m1[] = {r1a, r1b, r1c};
    int c1[] = {4, 4, 4};
    int e1[] = {1, 2};
    CHECK_EQ_INT(nearestExit(m1, 3, c1, e1, 2), 1);

    char r2a[] = ".";
    char *m2[] = {r2a};
    int c2[] = {1};
    int e2[] = {0, 0};
    CHECK_EQ_INT(nearestExit(m2, 1, c2, e2, 2), -1);

    char r3a[] = "+.+";
    char r3b[] = "...";
    char r3c[] = "+.+";
    char *m3[] = {r3a, r3b, r3c};
    int c3[] = {3, 3, 3};
    int e3[] = {1, 0};
    CHECK_EQ_INT(nearestExit(m3, 3, c3, e3, 2), 2);

    char r4a[] = "..";
    char *m4[] = {r4a};
    int c4[] = {2};
    int e4[] = {0, 0};
    CHECK_EQ_INT(nearestExit(m4, 1, c4, e4, 2), 1);

    char r5a[] = "++.+";
    char r5b[] = "...+";
    char r5c[] = "+++.";
    char *m5[] = {r5a, r5b, r5c};
    int c5[] = {4, 4, 4};
    int e5[] = {0, 2};
    CHECK_EQ_INT(nearestExit(m5, 3, c5, e5, 2), 3);

    puts("1926. Nearest Exit from Entrance in Maze: OK");
    return 0;
}
