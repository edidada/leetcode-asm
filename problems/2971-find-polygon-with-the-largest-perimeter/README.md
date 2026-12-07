# 2971. Find Polygon With the Largest Perimeter

[LeetCode](https://leetcode.com/problems/find-polygon-with-the-largest-perimeter/)

## 思路

将数组升序排序，并求出所有元素之和。从最大的边开始向前尝试：如果除当前边外的其余边之和大于当前边，则这些边可以组成多边形，且周长最大；否则去掉当前边继续尝试。全部尝试失败返回 `-1`。

## 复杂度

- 时间：O(n log n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
