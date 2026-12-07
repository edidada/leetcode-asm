# 2740. Find the Value of the Partition

[LeetCode](https://leetcode.com/problems/find-the-value-of-the-partition/)

## 思路

把数组排序后，任何划分的两部分都分别对应一段连续区间。为了让 `max(左) - min(右)` 最小，边界一定落在相邻两个元素之间，枚举相邻差取最小值即可。

## 复杂度

- 时间：O(n²)（插入排序），扫描 O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
