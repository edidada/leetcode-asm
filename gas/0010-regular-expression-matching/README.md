# 10. Regular Expression Matching

[LeetCode](https://leetcode.com/problems/regular-expression-matching/)

## 思路

二维 DP，`dp[i][j]` 表示 `s[0..i)` 能否被 `p[0..j)` 匹配，表按 21x21 开在 `.bss`（题面 `|s|, |p| <= 20`），每次调用用 `rep stosq` 清零。

- `dp[0][0] = 1`；首行当 `p[j-1] == '*'` 且 `j >= 2` 时 `dp[0][j] = dp[0][j-2]`（`x*` 可匹配空串）。
- `p[j-1] == '*'`：`dp[i][j] = dp[i][j-2] || (dp[i-1][j] && (p[j-2]=='.' || p[j-2]==s[i-1]))`
- 否则：`dp[i][j] = dp[i-1][j-1] && (p[j-1]=='.' || p[j-1]==s[i-1])`

答案取 `dp[n][m]`。下标用 `i*21 + j` 现算，不额外存行指针。

## 复杂度

- 时间：O(n·m)
- 空间：O(n·m)，512 字节静态表

## 文件

- `solution.s`：GAS / AT&T 语法（System V ABI）实现
- `test.c`：C 测试驱动（官方样例 + 3000 组随机与 C 版 DP 对拍）

> LeetCode 不直接支持汇编提交，本题在 `linux_gas` 分支以 GAS 重写，逻辑与 NASM 版一致，同样由 CI 的 C 测试程序验证。
