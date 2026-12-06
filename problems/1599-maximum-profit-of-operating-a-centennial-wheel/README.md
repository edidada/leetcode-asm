# 1599. Maximum Profit of Operating a Centennial Wheel

[LeetCode](https://leetcode.com/problems/maximum-profit-of-operating-a-centennial-wheel/)

## 思路

按轮次直接模拟。每轮先把新到达的游客加入等待队列，再让最多 4 人上轮，
利润加上本轮的票价收入并减去运行成本。记录利润达到最大值时对应的轮数；
若最大利润不为正，返回 -1。

## 复杂度

- 时间：O(n + 总人数 / 4)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
