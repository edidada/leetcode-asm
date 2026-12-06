# 3676. Count Bowl Subarrays

[LeetCode](https://leetcode.com/problems/count-bowl-subarrays/)

## 思路

固定左端后向右扩张，一旦中间最大值不小于左端值就不再可能成碗，可提前剪枝。

## 复杂度

- 时间：O(n^2)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
