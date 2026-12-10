# 810. Chalkboard XOR Game

[LeetCode](https://leetcode.com/problems/chalkboard-xor-game/)

## 思路

博弈结论：若所有数异或为 0，先手直接获胜；否则当元素个数为偶数时先手也能保证胜利，只有“异或非 0 且个数为奇数”才是后手胜。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
