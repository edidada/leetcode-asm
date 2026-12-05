# 2535. Difference Between Element Sum and Digit Sum of an Array

[LeetCode](https://leetcode.com/problems/difference-between-element-sum-and-digit-sum-of-an-array/)

## 思路

遍历数组累加得到元素和；对每个元素取绝对值后逐位除以 10，累加余数得到数字和；最后返回两者之差的绝对值。

## 复杂度

- 时间：O(n log m)，m 为元素大小
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
