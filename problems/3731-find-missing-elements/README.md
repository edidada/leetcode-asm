# 3731. Find Missing Elements

[LeetCode](https://leetcode.com/problems/find-missing-elements/)

## 思路

先遍历数组，求出最小值、最大值，并标记每个出现过的值。随后按升序扫描 `[min, max]` 区间，未标记的值就是缺失元素。由于值域只有 `1..100`，可以直接使用固定大小的标记数组。

## 复杂度

- 时间：O(n + R)，R 为值域大小，本题中为常数
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
