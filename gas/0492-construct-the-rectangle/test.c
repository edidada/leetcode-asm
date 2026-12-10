#include "leetcode.h"
#include "test_util.h"

static void check_case(int area, int expected_w, int expected_l)
{
    int return_size = -1;
    int *result = constructRectangle(area, &return_size);
    CHECK_EQ_INT(return_size, 2);
    CHECK_EQ_INT(result[0], expected_w);
    CHECK_EQ_INT(result[1], expected_l);
    CHECK_EQ_INT(result[0] * result[1], area);
}

int main(void)
{
    check_case(4, 2, 2);
    check_case(37, 37, 1);
    check_case(122122, 427, 286);
    check_case(1, 1, 1);
    check_case(2, 2, 1);
    check_case(6, 3, 2);

    puts("492. Construct the Rectangle: OK");
    return 0;
}
