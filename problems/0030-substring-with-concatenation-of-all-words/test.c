#include "test_util.h"

int *findSubstring(char *s, char **words, int wordsSize, int *returnSize);

/* 同算法的 C 参考：逐起点、逐段在未占用的词里线性匹配 */
static int ref_find(const char *s, char **words, int wn, int *out)
{
    int cnt = 0;
    if (wn <= 0) {
        return 0;
    }
    int L = (int)strlen(words[0]);
    if (L == 0) {
        return 0;
    }
    int n = (int)strlen(s);
    int need = L * wn;
    int *used = (int *)calloc((size_t)wn, sizeof(int));
    for (int i = 0; i + need <= n; i++) {
        memset(used, 0, sizeof(int) * (size_t)wn);
        int ok = 1;
        for (int t = 0; t < wn && ok; t++) {
            int pos = i + t * L;
            int hit = 0;
            for (int w = 0; w < wn; w++) {
                if (used[w]) {
                    continue;
                }
                if (memcmp(s + pos, words[w], (size_t)L) == 0) {
                    used[w] = 1;
                    hit = 1;
                    break;
                }
            }
            if (!hit) {
                ok = 0;
            }
        }
        if (ok) {
            out[cnt++] = i;
        }
    }
    free(used);
    return cnt;
}

static void check_case(const char *s, char **words, int wn, int expect_cnt)
{
    char *sc = (char *)malloc(strlen(s) + 1);
    strcpy(sc, s);
    int size = -1;
    int *got = findSubstring(sc, words, wn, &size);
    CHECK_STR_EQ(sc, s);

    static int exp[8192];
    int exp_n = ref_find(s, words, wn, exp);
    if (expect_cnt >= 0) {
        CHECK_EQ_INT(exp_n, expect_cnt);
    }
    CHECK_EQ_INT(size, exp_n);
    for (int i = 0; i < exp_n; i++) {
        CHECK_EQ_INT(got[i], exp[i]);
    }
    free(sc);
}

int main(void)
{
    {
        char *w[] = {(char *)"foo", (char *)"bar"};
        check_case("barfoothefoobarman", w, 2, 2);
    }
    {
        char *w[] = {(char *)"word", (char *)"good", (char *)"best", (char *)"word"};
        check_case("wordgoodgoodgoodbestword", w, 4, 0);
    }
    {
        char *w[] = {(char *)"ab", (char *)"ba", (char *)"ba"};
        check_case("abababab", w, 3, 0);
    }
    {
        char *w[] = {(char *)"a"};
        check_case("aaaa", w, 1, 4);
    }
    {
        char *w[] = {(char *)"a", (char *)"a"};
        check_case("aaa", w, 2, 2);
    }
    {
        int size = -1;
        int *got = findSubstring((char *)"abc", NULL, 0, &size);
        CHECK_EQ_INT(size, 0);
        CHECK(got != NULL);
    }

    /* 随机：s 由一个随机拼接串再夹上噪声构造，答案与参考实现比对 */
    unsigned seed = 20260101u;
    char *words[4];
    char wbuf[4][4];
    static char s[64];
    for (int it = 0; it < 200; it++) {
        int wn = 1 + (int)((seed = seed * 1103515245u + 12345u, (seed >> 16) % 3));
        int L = 1 + (int)((seed = seed * 1103515245u + 12345u, (seed >> 16) % 2));
        for (int w = 0; w < wn; w++) {
            for (int k = 0; k < L; k++) {
                seed = seed * 1103515245u + 12345u;
                wbuf[w][k] = (char)('a' + (seed >> 16) % 2);
            }
            wbuf[w][L] = '\0';
            words[w] = wbuf[w];
        }
        int pos = 0;
        for (int t = 0; t < wn; t++) {
            seed = seed * 1103515245u + 12345u;
            int pick = (int)((seed >> 16) % (unsigned)wn);
            memcpy(s + pos, words[pick], (size_t)L);
            pos += L;
        }
        s[pos] = '\0';
        check_case(s, words, wn, -1);
    }

    puts("30. Substring with Concatenation of All Words: OK");
    return 0;
}
