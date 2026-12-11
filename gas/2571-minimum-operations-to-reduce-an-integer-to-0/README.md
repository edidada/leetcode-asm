# 2571. Minimum Operations to Reduce an Integer to 0（GAS 版）

[LeetCode](https://leetcode.com/problems/minimum-operations-to-reduce-an-integer-to-0/)

## 思路

每次操作可以加减一个 2 的幂，相当于在二进制上做加法/减法。从低位扫描：

- 当前位是 `1`：至少需要一次操作，答案加一；
- 若下一位也是 `1`：用 `+1` 制造进位，把一串连续的 `1` 合并成一次减法，效果更优；
- 然后右移一位继续处理。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(log n)
- 空间：O(1)

