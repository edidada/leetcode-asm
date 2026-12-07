# 3147. Taking Maximum Energy From the Mystic Dungeon

[LeetCode](https://leetcode.com/problems/taking-maximum-energy-from-the-mystic-dungeon/)

## 思路

从某个位置 i 出发，会依次经过 i, i+k, i+2k, ...。倒序扫描数组，
令 `energy[i] += energy[i+k]`，累加后 `energy[i]` 就是从 i 出发能获得的总能量，
所有位置中的最大值即为答案。

## 复杂度

- 时间：O(n)
- 空间：O(1)（原地修改）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
