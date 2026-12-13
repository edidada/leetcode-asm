# 463. Island Perimeter

[LeetCode](https://leetcode.com/problems/island-perimeter/)

## 思路

每块陆地贡献 4 条边，与上下左右相邻的陆地各共享一条边（各减 2），遍历时只和已访问方向比较即可不重复。

## 复杂度

- 时间 O(mn)，空间 O(1)

## 文件

- `solution.asm` / `solution.s`：NASM / GAS 实现
- `test.c`：C 测试驱动（固定用例）

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
