# 2058. Find the Minimum and Maximum Number of Nodes Between Critical Points

[LeetCode](https://leetcode.com/problems/find-the-minimum-and-maximum-number-of-nodes-between-critical-points/)

## 思路

局部极值点指严格大于或严格小于左右邻居的节点。遍历一次链表记录所有极值点的下标：最小距离一定出现在相邻两个极值点之间，最大距离等于最后一个与第一个极值点下标之差。极值点少于两个时返回 `[-1, -1]`。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
