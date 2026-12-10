#include "test_util.h"

int robotSim(int *commands, int commandsSize, int **obstacles, int obstaclesSize, int *obstaclesColSize);

int main(void)
{
    int cs[1] = {2};
    int c1[3] = {4, -1, 3};
    CHECK_EQ_INT(robotSim(c1, 3, NULL, 0, cs), 25);

    int o0[2] = {2, 4};
    int *obs[1] = {o0};
    int c2[5] = {4, -1, 4, -2, 4};
    CHECK_EQ_INT(robotSim(c2, 5, obs, 1, cs), 65);

    int c3[4] = {1, -1, 1, -1};
    CHECK_EQ_INT(robotSim(c3, 4, NULL, 0, cs), 2);
    puts("874. Walking Robot Simulation: OK");
    return 0;
}