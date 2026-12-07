# 2928. Distribute Candies Among Children I

[LeetCode](https://leetcode.com/problems/distribute-candies-among-children-i/)

## 思路

枚举第一个和第二个孩子拿到的糖果数，第三个孩子的数量由 `n - a - b` 直接确定。只要三个数量都在 `[0, limit]` 内，就是一种合法分法。

## 复杂度

- 时间：O(limit²)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
