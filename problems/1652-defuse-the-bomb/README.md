# 1652. Defuse the Bomb

[LeetCode](https://leetcode.com/problems/defuse-the-bomb/)

## 思路

根据 `k` 的符号决定窗口方向：`k > 0` 时对每个位置累加其后 `k` 个元素，`k < 0` 时累加其前 `|k|` 个元素，下标通过取模实现循环；`k = 0` 时结果全为 0。

## 复杂度

- 时间：O(n·|k|)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
