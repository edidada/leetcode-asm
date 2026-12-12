# 1432. Max Difference You Can Get From Changing an Integer（GAS 版）

[LeetCode](https://leetcode.com/problems/max-difference-you-can-get-from-changing-an-integer/)

## 思路

把 `num` 的十进制各位拆开，只做两类操作：

- 最大值：从最高位找第一个不是 `9` 的数字 `d`，把所有 `d` 替换成 `9`。
- 最小值：若最高位不是 `1`，把所有最高位数字替换成 `1`；否则从次高位开始找第一个既不是 `0` 也不是 `1` 的数字 `d`，把所有 `d` 替换成 `0`；若不存在则保持不变。

两者相减即为答案。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(位数)
- 空间：O(1)

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
