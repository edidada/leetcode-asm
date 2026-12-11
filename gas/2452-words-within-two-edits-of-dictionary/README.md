# 2452. Words Within Two Edits of Dictionary（GAS 版）

[LeetCode](https://leetcode.com/problems/words-within-two-edits-of-dictionary/)

## 思路

对每个查询词，逐个与字典中的单词比较，统计同位置不同字符的个数（超过 2 即可提前停止）。只要存在差异不超过 2 的字典单词，就把该查询词加入静态指针数组。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(q · d · L)
- 空间：O(q)

