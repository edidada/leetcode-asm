# 1763. Longest Nice Substring（GAS 版）

[LeetCode](https://leetcode.com/problems/longest-nice-substring/)

## 思路

枚举所有子串，用两个 26 位掩码记录大小写字母集合，掩码相等即为 nice 子串。

## GAS 要点

- 掩码用 32 位寄存器；每扩展一个字符就立即比较掩码并更新最优区间。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2)
- 空间：O(n)
