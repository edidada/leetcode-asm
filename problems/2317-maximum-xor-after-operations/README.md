# 2317. Maximum XOR After Operations

[LeetCode](https://leetcode.com/problems/maximum-xor-after-operations/)

## 思路

操作允许重新分配某些二进制位，但不能凭空产生原数组中从未出现过的位。

对于原数组中任意出现过的位，都可以通过操作把它安排到异或结果中；未出现过的位则无法得到。因此最大异或值就是所有元素的按位或。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
