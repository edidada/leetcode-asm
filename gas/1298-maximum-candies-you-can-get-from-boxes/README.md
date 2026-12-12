# 1298. Maximum Candies You Can Get from Boxes（GAS 版）

[LeetCode](https://leetcode.com/problems/maximum-candies-you-can-get-from-boxes/)

## 思路

维护三张表：

- `haveBox[i]`：这个盒子是否已经到手；
- `unlocked[i]`：是否已经拿到这个盒子的钥匙；
- `opened[i]`：是否已经打开过。

循环扫描所有盒子：只要「到手 && 没打开 && （本身敞开或有钥匙）」，就打开它，累加糖果、把钥匙和盒内盒子加入表。一轮里只要有进展就再扫一轮，直到没有新盒子能打开为止。

## GAS 要点

- 入口遵循 System V AMD64 ABI，`.globl` / `.type` / `.size` 导出符号，末尾用 `.section .note.GNU-stack,"",@progbits` 标记栈不可执行。

## 复杂度

- 时间：O(n^2 + 边数)
- 空间：O(n)
## 文件

- `solution.s`：GAS/AT&T x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
