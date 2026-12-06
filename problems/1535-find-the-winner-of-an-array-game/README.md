# 1535. Find the Winner of an Array Game

[LeetCode](https://leetcode.com/problems/find-the-winner-of-an-array-game/)

## 思路

按规则模拟：维护当前擂主和它的连胜次数，让后面的元素依次挑战。
连胜达到 k 次就返回；如果扫描完整个数组仍未达到 k，当前擂主必为最大值，直接返回。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
