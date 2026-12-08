# 3208. Alternating Groups II

[LeetCode](https://leetcode.com/problems/alternating-groups-ii/)

## 思路

环形数组的窗口可以复制成 2n 的线性数组处理。维护长度为 k 的窗口内相邻相等对数（坏对数），滑动时删掉左边一对、加入右边一对。坏对数为 0 时该起点构成交替组。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
