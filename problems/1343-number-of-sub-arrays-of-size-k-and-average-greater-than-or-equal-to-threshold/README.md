# 1343. Number of Sub-arrays of Size K and Average Greater than or Equal to Threshold

[LeetCode](https://leetcode.com/problems/number-of-sub-arrays-of-size-k-and-average-greater-than-or-equal-to-threshold/)

## 思路

用滑动窗口维护长度为 k 的区间和，每进一个元素就减去滑出的元素；和 >= k*threshold 即平均值达标，计数加一。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
