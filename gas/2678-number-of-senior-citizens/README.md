# 2678. Number of Senior Citizens（GAS 版）

[LeetCode](https://leetcode.com/problems/number-of-senior-citizens/)

## 思路

每个乘客信息长度为 18，其中下标 11 和 12 是年龄的两位数字字符。把这两个字符转成数字组合成年龄，统计严格大于 60 的人数。

## GAS 要点

- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

