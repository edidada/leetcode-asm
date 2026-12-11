# 2231. Largest Number After Digit Swaps by Parity（GAS 版）

[LeetCode](https://leetcode.com/problems/largest-number-after-digit-swaps-by-parity/)

## 思路

相同奇偶性的数字之间可以任意交换。把各位数字按低位到高位存入栈数组，然后在同奇偶性的数字内部做选择排序：低位在前时按升序排列，等价于在高位在前时按降序排列，从而把较大的数字放到更高的数位。最后从左到右重新组合成整数。

## GAS 要点

- 32 位除法用 divl，每次除法前把 edx 清零。
- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(d²)，d 为位数（至多 10）
- 空间：O(d)

