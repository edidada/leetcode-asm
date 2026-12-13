# 423. Reconstruct Original Digits from English

[LeetCode](https://leetcode.com/problems/reconstruct-original-digits-from-english/)

## 思路

统计 26 个字母频次。zero/two/four/six/eight 含唯一字母 z/w/u/x/g，先定出 0、2、4、6、8；再由 one=o-0-2-4、three=h-8、five=f-4、seven=s-6、nine=i-5-6-8 推出其余数字，最后按升序输出。

## 复杂度

- 时间：O(n)
- 空间：O(1)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。