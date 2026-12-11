# 2446. Determine if Two Events Have Conflict（GAS 版）

[LeetCode](https://leetcode.com/problems/determine-if-two-events-have-conflict/)

## 思路

把 `"HH:MM"` 格式的时间转换成分钟数，得到两个闭区间。若 `start1 <= end2` 且 `start2 <= end1`，则两个事件冲突。

## GAS 要点

- 公共逻辑抽成 .L 局部子程序，用 call 复用。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)

