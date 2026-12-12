#include <stdbool.h>
#include "test_util.h"

bool isRobotBounded(char *instructions);

int main(void)
{
    CHECK(isRobotBounded("GGLLGG") == true);
    CHECK(isRobotBounded("GG") == false);
    CHECK(isRobotBounded("GL") == true);
    CHECK(isRobotBounded("GLGLG") == true);
    CHECK(isRobotBounded("GRGL") == false);
    CHECK(isRobotBounded("GLRLLGLL") == true);
    puts("1041. Robot Bounded In Circle: OK");
    return 0;
}