# 1486. XOR Operation in an Array

[LeetCode](https://leetcode.com/problems/xor-operation-in-an-array/)

## 思路

按定义构造数组元素 `nums[i] = start + 2 * i`，依次与结果异或。由于异或满足交换律和结合律，遍历一遍即可。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
