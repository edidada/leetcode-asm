# 3127. Make a Square with the Same Color

[LeetCode](https://leetcode.com/problems/make-a-square-with-the-same-color/)

## 思路

最多只能修改一个格子，因此某个 2x2 方块能变成同色，当且仅当它当前的
黑色格子数为 0、1、3 或 4（即两种颜色的数量不是 2 比 2）。
枚举 3x3 中全部四个 2x2 方块判断即可。

## 复杂度

- 时间：O(1)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
