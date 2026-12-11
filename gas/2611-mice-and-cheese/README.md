# 2611. Mice and Cheese（GAS 版）

[LeetCode](https://leetcode.com/problems/mice-and-cheese/)

## 思路

先假设所有老鼠都吃第二块奶酪，答案为 `sum(reward2)`。把每只老鼠换成第一块奶酪的收益差 `reward1[i] - reward2[i]` 排序，选最大的 `k` 个差值加上即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n)
- 空间：O(n)

