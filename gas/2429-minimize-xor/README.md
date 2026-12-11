# 2429. Minimize XOR（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-xor/)

## 思路

结果中 1 的个数必须等于 `num2` 的 popcount。为了让异或值最小，先从高位开始复用 `num1` 中已有的 1；如果还需要更多 1，再从低位开始填充 `num1` 中为 0 的位。

## GAS 要点

- 位掩码用 btl 逐位判断。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log V)
- 空间：O(1)

