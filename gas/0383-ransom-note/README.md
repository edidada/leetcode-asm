# 383. Ransom Note（GAS 版）

[LeetCode](https://leetcode.com/problems/ransom-note/)

## 思路

统计杂志字母数量，再用赎金信逐字消耗，出现负数即失败。

## GAS 要点

- decl 后 js 直接检测计数变负。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n+m)
- 空间：O(1)
