# 1298. Maximum Candies You Can Get from Boxes

[LeetCode](https://leetcode.com/problems/maximum-candies-you-can-get-from-boxes/)

## 思路

维护三张表：

- `haveBox[i]`：这个盒子是否已经到手；
- `unlocked[i]`：是否已经拿到这个盒子的钥匙；
- `opened[i]`：是否已经打开过。

循环扫描所有盒子：只要「到手 && 没打开 && （本身敞开或有钥匙）」，就打开它，累加糖果、把钥匙和盒内盒子加入表。一轮里只要有进展就再扫一轮，直到没有新盒子能打开为止。

## 复杂度

- 时间：O(n^2 + 边数)
- 空间：O(n)
## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
