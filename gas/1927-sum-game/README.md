# 1927. Sum Game（GAS 版）

[LeetCode](https://leetcode.com/problems/sum-game/)

## 思路

问号总数为奇数时 Alice 必胜；否则 Bob 仅在 2*(sL-sR) 等于 9*(qR-qL) 时能和局。

## GAS 要点

- 返回真表示 Alice 获胜；用 setne 把不等式结果转成 0/1。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n)
- 空间：O(1)
