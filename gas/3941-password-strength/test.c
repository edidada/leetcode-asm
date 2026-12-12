#include <stdbool.h>
#include "test_util.h"

int passwordStrength(char *password);

int main(void)
{
    char a[] = "aA1!";
    CHECK_EQ_INT(passwordStrength(a), 11);
    char b[] = "aaa";
    CHECK_EQ_INT(passwordStrength(b), 1);
    char c[] = "A1";
    CHECK_EQ_INT(passwordStrength(c), 5);
    char d[] = "";
    CHECK_EQ_INT(passwordStrength(d), 0);
    char e[] = "!!@@#$";
    CHECK_EQ_INT(passwordStrength(e), 20);

    puts("3941. Password Strength: OK");
    return 0;
}