# 3272. Find the Count of Good Integers

[LeetCode](https://leetcode.com/problems/find-the-count-of-good-integers/)

## 思路

枚举回文串的前半部分（`h = (n+1)/2` 位），镜像构造出 n 位回文，判断是否
能被 k 整除。若可以，则它的数字多重集合中任意排列都是「好整数」。
用 40 位打包多重集合计数做哈希去重，每个新集合累加：
`n! / prod(cnt!) - (n-1)! / ((cnt0-1)! * prod_{d>0} cnt[d]!)`（去掉前导零）。

## 复杂度

- 时间：O(9 * 10^(h-1) * n)
- 空间：O(哈希表大小)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
