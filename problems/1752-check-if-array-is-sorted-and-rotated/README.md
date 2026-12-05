# 1752. Check if Array Is Sorted and Rotated

[LeetCode](https://leetcode.com/problems/check-if-array-is-sorted-and-rotated/)

## 思路

对每个下标 `i`，把 `nums[i]` 与循环意义下的下一个元素 `nums[(i+1) % n]` 比较，统计严格下降的次数。非降序且轮转的数组最多只允许出现一次下降（从最大值回到最小值处）。下降次数不超过 1 则返回 `true`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
