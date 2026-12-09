# 3895. Count Digit Appearances

[LeetCode](https://leetcode.com/problems/count-digit-appearances/)

## 思路

对每个元素反复用 `div 10` 拆出末位，末位等于 `digit` 就累加；元素为 0 时单独判断是否统计 `0`。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
