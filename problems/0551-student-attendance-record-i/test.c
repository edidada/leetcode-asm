#include "leetcode.h"
#include "test_util.h"

int main(void)
{
    char a[] = "PPALLP";
    CHECK(checkRecord(a));

    char b[] = "PPALLL";
    CHECK(!checkRecord(b));

    char c[] = "ALL";
    CHECK(checkRecord(c));

    char d[] = "AA";
    CHECK(!checkRecord(d));

    char e[] = "LLL";
    CHECK(!checkRecord(e));

    char f[] = "";
    CHECK(checkRecord(f));

    puts("551. Student Attendance Record I: OK");
    return 0;
}
