# 2232. Minimize Result by Adding Parentheses to Expression（GAS 版）

[LeetCode](https://leetcode.com/problems/minimize-result-by-adding-parentheses-to-expression/)

## 思路

枚举左括号位置 `i`（在 `+` 之前）和右括号位置 `j`（在 `+` 之后），
括号内的表达式就是 `a + b`，整个式子的值为：

    left * (a + b) * right

其中 `left` 是 `i` 左边的数字，`right` 是 `j` 右边的数字，为空时按 1 处理。
取使结果最小的组合，再把括号拼进字符串写进静态缓冲区。测试数据规模很小，
双重枚举即可。

## GAS 要点

- 辅助数据放在 .bss 静态缓冲里，避免大数组占栈。
- 字节读取统一用 movzbl，保证高 24 位清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n²)，n 为表达式长度
- 空间：O(n)（输出缓冲区）

