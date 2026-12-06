# 1317. Convert Integer to the Sum of Two No-Zero Integers

[LeetCode](https://leetcode.com/problems/convert-integer-to-the-sum-of-two-no-zero-integers/)

## 思路

从小到大枚举第一个数 A，令 B = n - A。
分别检查 A 和 B 的十进制表示中是否含数字 0；第一个满足条件的组合即为答案。
结果写入静态的两元素缓冲区，并通过 `returnSize` 返回长度 2。

## 复杂度

- 时间：O(n log n)，实际枚举次数很少
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
