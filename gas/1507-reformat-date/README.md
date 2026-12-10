# 1507. Reformat Date（GAS 版）

[LeetCode](https://leetcode.com/problems/reformat-date/)

## 思路

解析日 月 年格式，输出 YYYY-MM-DD。

## GAS 要点

- 月份名表每项 4 字节，用序号乘 4 定位；年份四位数逐位除法拆解。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(1)
- 空间：O(1)
