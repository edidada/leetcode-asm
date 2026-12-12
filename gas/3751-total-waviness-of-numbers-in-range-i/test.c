#include "test_util.h"

int totalWaviness(int num1, int num2);

int main(void)
{
    CHECK_EQ_INT(totalWaviness(120, 130), 3);
    CHECK_EQ_INT(totalWaviness(198, 202), 3);
    CHECK_EQ_INT(totalWaviness(1, 9), 0);
    CHECK_EQ_INT(totalWaviness(4848, 4848), 2);

    puts("3751. Total Waviness of Numbers in Range I: OK");
    return 0;
}
