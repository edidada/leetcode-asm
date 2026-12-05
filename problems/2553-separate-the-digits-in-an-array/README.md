# 2553. Separate the Digits in an Array

[LeetCode](https://leetcode.com/problems/separate-the-digits-in-an-array/)

## 思路

依次处理每个数：不断对 10 取余得到最低位，暂存到栈上的小数组里，得到的顺序是低位在前；再从后往前写入静态结果数组，就得到按原顺序排列的各位数字。

## 复杂度

- 时间：O(总位数)
- 空间：O(总位数)（静态结果缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
