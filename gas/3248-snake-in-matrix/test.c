#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int finalPositionOfSnake(int n, char **commands, int commandsSize);

int main(void)
{
    char *c1[] = {"DOWN", "RIGHT", "UP"};
    CHECK_EQ_INT(finalPositionOfSnake(3, c1, 3), 1);

    char *c2[] = {"RIGHT", "DOWN"};
    CHECK_EQ_INT(finalPositionOfSnake(2, c2, 2), 3);

    char *c3[] = {"DOWN", "DOWN", "RIGHT"};
    CHECK_EQ_INT(finalPositionOfSnake(3, c3, 3), 7);

    char *c4[] = {"DOWN", "RIGHT", "RIGHT"};
    CHECK_EQ_INT(finalPositionOfSnake(4, c4, 3), 6);

    puts("3248. Snake in Matrix: OK");
    return 0;
}
