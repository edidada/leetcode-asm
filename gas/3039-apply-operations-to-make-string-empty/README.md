# 3039. Apply Operations to Make String Empty（GAS 版）

[LeetCode](https://leetcode.com/problems/apply-operations-to-make-string-empty/)

## 思路

每轮删除每种字符当前最靠前的一次出现。最后一轮之前，出现次数小于最大频次的字符已经全部消失；出现次数等于最大频次的字符各剩下最后一次出现。按原字符串顺序收集这些位置即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 大块清零用 rep stos，前面先 cld 明确方向标志。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

