# 1417. Reformat The String（GAS 版）

[LeetCode](https://leetcode.com/problems/reformat-the-string/)

## 思路

统计字母与数字数量，相差超过 1 时无法交替，返回空串；否则按多者在前交替写入。

## GAS 要点

- 字母判定用 ASCII 区间 48-57、65-90、97-122；输出位置用序号乘 2 定位。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
