# 2266. Count Number of Texts（GAS 版）

[LeetCode](https://leetcode.com/problems/count-number-of-texts/)

## 思路

设 `dp[i]` 为前 `i` 次按键能表示的文本数量。考虑末尾连续的相同数字：

- 单独按一次：`dp[i-1]`
- 连续按两次：`dp[i-2]`
- 连续按三次：`dp[i-3]`
- 若数字是 `7` 或 `9`，连续按四次也可以：`dp[i-4]`

因此 `dp[i]` 是这些合法情况之和，每一步对 `1000000007` 取模。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)

