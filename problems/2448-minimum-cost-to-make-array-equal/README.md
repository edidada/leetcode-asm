# 2448. Minimum Cost to Make Array Equal

[LeetCode](https://leetcode.com/problems/minimum-cost-to-make-array-equal/)

## 思路

总代价关于目标值是凸函数，最优目标为加权中位数。用二分查找定位中位数：比较 `f(mid)` 与 `f(mid+1)`，若前者不大于后者就向左收缩，否则向右收缩。最后用 64 位整数计算总代价。

## 复杂度

- 时间：O(n log V)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
