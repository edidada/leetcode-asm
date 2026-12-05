# 1720. Decode XORed Array

[LeetCode](https://leetcode.com/problems/decode-xored-array/)

## 思路

已知 `result[0] = first` 且 `encoded[i] = result[i] ^ result[i+1]`，两边同时异或 `result[i]` 得 `result[i+1] = result[i] ^ encoded[i]`。顺序递推即可，结果写入静态缓冲区并设置返回长度。

## 复杂度

- 时间：O(n)
- 空间：O(n)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过 CI 的 C 测试程序验证。
