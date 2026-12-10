# 1496. Path Crossing（GAS 版）

[LeetCode](https://leetcode.com/problems/path-crossing/)

## 思路

用坐标哈希表记录走过的点，每走一步若坐标已存在则说明路径交叉。

## GAS 要点

- 坐标编码为 (x+10000)*20001 + (y+10000)；开放寻址加乘法散列，rep stosl 清表。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(n)
