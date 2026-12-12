# 781. Rabbits in Forest（GAS 版）

[LeetCode](https://leetcode.com/problems/rabbits-in-forest/)

## 思路

报同一个数 `r` 的兔子，最多 `r+1` 只可以同色。统计每个答案出现次数 `c`，该颜色组数 `ceil(c/(r+1))`，总数累加 `组数×(r+1)`。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n + 1000)
- 空间：O(1)

