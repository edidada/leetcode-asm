#include <stdbool.h>
#include "test_util.h"

char **printVertically(char *s, int *returnSize);

int main(void)
{
    int rs = 0;
    char **out = printVertically("HOW ARE YOU", &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_STR_EQ(out[0], "HAY");
    CHECK_STR_EQ(out[1], "ORO");
    CHECK_STR_EQ(out[2], "WEU");

    rs = 0;
    char **o2 = printVertically("TO BE OR NOT TO BE", &rs);
    CHECK_EQ_INT(rs, 3);
    CHECK_STR_EQ(o2[0], "TBONTB");
    CHECK_STR_EQ(o2[1], "OEROOE");
    CHECK_STR_EQ(o2[2], "   T");

    rs = 0;
    char **o3 = printVertically("CONTEST IS COMING", &rs);
    CHECK_EQ_INT(rs, 7);
    CHECK_STR_EQ(o3[0], "CIC");
    CHECK_STR_EQ(o3[1], "OSO");
    CHECK_STR_EQ(o3[2], "N M");
    CHECK_STR_EQ(o3[3], "T I");
    CHECK_STR_EQ(o3[4], "E N");
    CHECK_STR_EQ(o3[5], "S G");
    CHECK_STR_EQ(o3[6], "T");

    rs = 0;
    char **o4 = printVertically("A", &rs);
    CHECK_EQ_INT(rs, 1);
    CHECK_STR_EQ(o4[0], "A");

    puts("1324. Print Words Vertically: OK");
    return 0;
}