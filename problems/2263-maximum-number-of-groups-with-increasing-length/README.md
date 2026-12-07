# 2263. Maximum Number of Groups With Increasing Length

[LeetCode](https://leetcode.com/problems/maximum-number-of-groups-with-increasing-length/)

## 思路

将 `usageLimits` 升序排序，然后从左到右累加可用次数。如果要构造长度分别为
`1,2,...,g` 的 `g` 个组，至少需要 `g*(g+1)/2` 个元素。只要当前累计值达到
下一个组所需的元素数，就让组数加一。

## 复杂度

- 时间：O(n log n)
- 空间：O(log n)（快速排序递归栈）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
