# 3012. Minimize Length of Array Using Operations

[LeetCode](https://leetcode.com/problems/minimize-length-of-array-using-operations/)

## 思路

设数组最小值为 `mi`。如果存在元素不是 `mi` 的倍数，做一次取模就能得到小于 `mi` 的正数，再用它消掉其他元素，答案为 1。否则所有元素都是 `mi` 的倍数，统计 `mi` 的个数 `cnt`，两两配对后剩下 `ceil(cnt / 2)` 个。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
