# 765. Couples Holding Hands

[LeetCode](https://leetcode.com/problems/couples-holding-hands/)

## 思路

情侣编号是 `x` 与 `x^1`。先用 `pos[]` 记下每个人坐的位置，再从前往后每两个座位检查一次：若两人不是一对，就把其中一人情侣的另一半从它当前座位换过来。每次交换都能修好当前这一对，所以贪心最优。

## 复杂度

- 时间 O(n)，空间 O(n)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
