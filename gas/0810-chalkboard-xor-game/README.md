# 810. Chalkboard XOR Game（GAS 版）

[LeetCode](https://leetcode.com/problems/chalkboard-xor-game/)

## 思路

博弈结论：若所有数异或为 0，先手直接获胜；否则当元素个数为偶数时先手也能保证胜利，只有“异或非 0 且个数为奇数”才是后手胜。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)

