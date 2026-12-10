#include "test_util.h"

int maxNumberOfBalloons(char *text);

int main(void)
{
    CHECK_EQ_INT(maxNumberOfBalloons("nlaebolko"), 1);
    CHECK_EQ_INT(maxNumberOfBalloons("loonbalxballpoon"), 2);
    CHECK_EQ_INT(maxNumberOfBalloons("leetcode"), 0);
    CHECK_EQ_INT(maxNumberOfBalloons("balon"), 0);
    CHECK_EQ_INT(maxNumberOfBalloons("balloonballoon"), 2);

    puts("1189. Maximum Number of Balloons: OK");
    return 0;
}
