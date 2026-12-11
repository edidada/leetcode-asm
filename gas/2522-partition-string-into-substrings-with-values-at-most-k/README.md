# 2522. Partition String Into Substrings With Values at Most K（GAS 版）

[LeetCode](https://leetcode.com/problems/partition-string-into-substrings-with-values-at-most-k/)

## 思路

贪心划分：从左向右尽量延长当前子串，只要其数值不超过 `k` 就继续纳入下一位；
一旦会超过 `k`，就在此之前切分，当前位作为新子串的开头。

如果某一位数字本身大于 `k`，任何子串都无法包含它，直接返回 -1。

## GAS 要点

- 常量乘法用三操作数 imulq，省掉额外寄存器。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

