# 2306. Naming a Company（GAS 版）

[LeetCode](https://leetcode.com/problems/naming-a-company/)

## 思路

交换两个单词的首字母后，新名字必须都不在原数组中。按首字母把单词分组，并统计
每组中不同的后缀。对于两个不同的首字母组 `a`、`b`，设它们共有 `common` 个
相同后缀，则合法交换方案数为 `2 * (uniq[a]-common) * (uniq[b]-common)`，其中
因子 2 是因为两个名字的先后顺序会产生不同的公司名。枚举所有首字母对并累加。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n log n + 26² * n)
- 空间：O(n)

