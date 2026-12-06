# 1762. Buildings With an Ocean View

[LeetCode](https://leetcode.com/problems/buildings-with-an-ocean-view/)

## 思路

一栋楼能看到海，当且仅当它严格高于它右侧的所有楼。从右往左扫描并维护右侧最高高度，
满足条件的下标先逆序收集，最后翻转得到升序结果。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
