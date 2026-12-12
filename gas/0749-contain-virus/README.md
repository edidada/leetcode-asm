# 749. Contain Virus（GAS 版）

[LeetCode](https://leetcode.com/problems/)

## 思路

逐日模拟：先 BFS 找出所有感染区域并统计各区域接壤的唯一空格数，选出威胁最大的区域建墙（墙数累加接壤空格数）并整体标为隔离；其余区域把接壤空格全部转为感染，重复直到无区域。邻居表预计算，避免内层重复取模。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度



