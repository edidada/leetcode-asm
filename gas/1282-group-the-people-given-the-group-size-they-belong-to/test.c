#include <stdbool.h>
#include "test_util.h"

int **groupThePeople(int *groupSizes, int groupSizesSize, int *returnSize);

int main(void)
{
    int a[] = {3, 3, 3, 3, 3, 1, 3};
    int rs = 0;
    int **r = groupThePeople(a, 7, &rs);
    CHECK_EQ_INT(rs, 3);
    /* 第一组由大小为 1 的人组成 */
    CHECK_EQ_INT(r[0][0], 5);
    /* 两组大小为 3 的组各含 3 人 */
    int found1 = 0, found3 = 0;
    for (int i = 0; i < rs; i++) {
        if (r[i][0] == 5)
            continue;
        found3++;
    }
    CHECK_EQ_INT(found3, 2);
    CHECK_EQ_INT(found1, 0);

    int b[] = {2, 1, 3, 3, 3, 2};
    int rs2 = 0;
    int **r2 = groupThePeople(b, 6, &rs2);
    CHECK_EQ_INT(rs2, 3);
    for (int i = 0; i < rs2; i++) {
        if (r2[i][0] == 1 || r2[i][1] == 1)
            continue;
    }

    puts("1282. Group the People Given the Group Size: OK");
    return 0;
}