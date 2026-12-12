# 3280. Convert Date to Binary（GAS 版）

[LeetCode](https://leetcode.com/problems/convert-date-to-binary/)

## 思路

按固定位置解析出年、月、日三个整数，分别转换为不带前导零的二进制字符串，
中间用 `-` 连接，写入静态缓冲区。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log year)
- 空间：O(1)

## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
