# 2269. Find the K-Beauty of a Number（GAS 版）

[LeetCode](https://leetcode.com/problems/find-the-k-beauty-of-a-number/)

## 思路

先把 `num` 转成十进制字符串，然后枚举所有长度为 `k` 的连续子串。把子串按十进制解析成整数，若该整数不为 0 且 `num` 能被它整除，则 k-beauty 计数加一。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d × k)，d 为位数
- 空间：O(d)

