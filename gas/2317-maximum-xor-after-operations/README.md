# 2317. Maximum XOR After Operations（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-xor-after-operations/)

## 思路

操作允许重新分配某些二进制位，但不能凭空产生原数组中从未出现过的位。

对于原数组中任意出现过的位，都可以通过操作把它安排到异或结果中；未出现过的位则无法得到。因此最大异或值就是所有元素的按位或。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

