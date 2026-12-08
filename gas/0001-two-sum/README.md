# 1. Two Sum（GAS 版）

[LeetCode](https://leetcode.com/problems/two-sum/)

## 思路

双重循环枚举下标对 `(i, j)`，找到 `nums[i] + nums[j] == target` 后把两个下标写入 `.bss` 段的静态缓冲区 `two_sum_result`，并通过 `rax` 返回其地址，`*returnSize` 写 2。

## GAS 要点

- `leaq two_sum_result(%rip), %r8`：RIP 相对寻址取得静态缓冲区地址。
- 操作数顺序为 `源, 目的`，寄存器带 `%`，立即数带 `$`。
- `.globl` / `.type` / `.size` 声明函数符号，便于链接器与 C 调用。
- `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)
- 空间：O(1)
