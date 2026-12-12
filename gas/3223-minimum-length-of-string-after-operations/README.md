# 3223. Minimum Length of String After Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-length-of-string-after-operations/)

## 思路

分别统计每个字符的出现次数。对于出现次数 c > 0 的字符，操作最终能把数量压到：奇数时为 1，偶数时为 2。把所有字符的贡献相加即可。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

