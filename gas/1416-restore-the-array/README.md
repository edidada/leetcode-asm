# 1416. Restore The Array（GAS 版）

[LeetCode](https://leetcode.com/problems/restore-the-array/)

## 思路

`dp[i]` 表示把前 `i` 个字符拆成合法数组的方案数，`dp[0] = 1`。

从每个 `i` 出发向右扩展数字：逐位累加 `num = num*10 + digit`，一旦 `num > k` 就停止（继续扩展只会更大）。对每个满足 `1 <= num <= k` 的终点 `j`，把 `dp[i]` 加到 `dp[j+1]`。

`s[i] == '0'` 的位置不能作为数字起点（前导零非法），直接跳过。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n·log k)
- 空间：O(n)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
