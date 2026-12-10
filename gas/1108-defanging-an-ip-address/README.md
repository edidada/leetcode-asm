# 1108. Defanging an IP Address（GAS 版）

[LeetCode](https://leetcode.com/problems/defanging-an-ip-address/)

## 思路

把每个点号替换成方括号包裹的点号。

## GAS 要点

- 写入时一次输出 3 个字节并把下标加 3。
- 入口遵循 System V AMD64 ABI，.globl / .type / .size 导出符号，末尾用 .section .note.GNU-stack,"",@progbits 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
