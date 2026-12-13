# 713. Subarray Product Less Than K

[LeetCode](https://leetcode.com/problems/subarray-product-less-than-k/)

## 思路

滑动窗口维护窗口内乘积：右端右移时乘入，乘积不小于 k 就不断左移收缩，收缩后窗口内以右端结尾的所有子数组都合法，累加窗口长度。

## 复杂度

- 时间 O(n)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
