# 2231. Largest Number After Digit Swaps by Parity

[LeetCode](https://leetcode.com/problems/largest-number-after-digit-swaps-by-parity/)

## 思路

相同奇偶性的数字之间可以任意交换。把各位数字按低位到高位存入栈数组，然后在同奇偶性的数字内部做选择排序：低位在前时按升序排列，等价于在高位在前时按降序排列，从而把较大的数字放到更高的数位。最后从左到右重新组合成整数。

## 复杂度

- 时间：O(d²)，d 为位数（至多 10）
- 空间：O(d)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
