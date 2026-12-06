# 2311. Longest Binary Subsequence Less Than or Equal to K

[LeetCode](https://leetcode.com/problems/longest-binary-subsequence-less-than-or-equal-to-k/)

## 思路

从右往左贪心选择：

- 每个 `0` 都可以选，因为增加 `0` 不会改变二进制数值；
- 对于每个 `1`，它右边已经选了 `zeros + ones` 个字符，因此它的位权是 `2^(zeros + ones)`。

如果这个位权不超过当前剩余的 `k`，就选它并从 `k` 中减去；否则跳过。由于 `k <= 10^9 < 2^30`，指数超过 30 的 `1` 一定不能选。

最终答案为选中的 `0` 与 `1` 的总数。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
