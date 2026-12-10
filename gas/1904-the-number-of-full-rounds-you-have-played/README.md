# 1904. The Number of Full Rounds You Have Played（GAS 版）

[LeetCode](https://leetcode.com/problems/the-number-of-full-rounds-you-have-played/)

## 思路

把时间解析成分钟，登出早于登入则加一天；登入向上取整到 15 分钟、登出向下取整，差值除以 15 即回合数。

## GAS 要点

- 上取整写成加 14 再除；结果非正时返回 0。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
