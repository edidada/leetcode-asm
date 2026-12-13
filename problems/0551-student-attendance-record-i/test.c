#include <stdbool.h>
#include "test_util.h"

bool checkRecord(char *s);

int main(void)
{
    {
        char s[] = "PPALLP";
        CHECK(checkRecord(s) == true);
    }
    {
        char s[] = "PPALLL";
        CHECK(checkRecord(s) == false);
    }
    {
        char s[] = "AA";
        CHECK(checkRecord(s) == false);
    }
    {
        char s[] = "LLL";
        CHECK(checkRecord(s) == false);
    }
    {
        char s[] = "ALLAPPL";
        CHECK(checkRecord(s) == true);
    }

    puts("551. Student Attendance Record I: OK");
    return 0;
}