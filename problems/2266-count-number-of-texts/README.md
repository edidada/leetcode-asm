# 2266. Count Number of Texts

[LeetCode](https://leetcode.com/problems/count-number-of-texts/)

## 思路

设 `dp[i]` 为前 `i` 次按键能表示的文本数量。考虑末尾连续的相同数字：

- 单独按一次：`dp[i-1]`
- 连续按两次：`dp[i-2]`
- 连续按三次：`dp[i-3]`
- 若数字是 `7` 或 `9`，连续按四次也可以：`dp[i-4]`

因此 `dp[i]` 是这些合法情况之和，每一步对 `1000000007` 取模。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
