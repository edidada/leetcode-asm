# 2232. Minimize Result by Adding Parentheses to Expression

[LeetCode](https://leetcode.com/problems/minimize-result-by-adding-parentheses-to-expression/)

## 思路

枚举左括号位置 `i`（在 `+` 之前）和右括号位置 `j`（在 `+` 之后），
括号内的表达式就是 `a + b`，整个式子的值为：

    left * (a + b) * right

其中 `left` 是 `i` 左边的数字，`right` 是 `j` 右边的数字，为空时按 1 处理。
取使结果最小的组合，再把括号拼进字符串写进静态缓冲区。测试数据规模很小，
双重枚举即可。

## 复杂度

- 时间：O(n²)，n 为表达式长度
- 空间：O(n)（输出缓冲区）

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
