# 819. Most Common Word

[LeetCode](https://leetcode.com/problems/most-common-word/)

## 思路

扫描段落，按"连续字母"切词并在拷贝时转小写，得到小写词表；随后排除禁用词，统计每个候选词的出现次数，取次数最多的那个。

## 复杂度

- 时间：O(W^2 * L)
- 空间：O(W * L)

## 文件

- `solution.asm`：NASM x86-64（System V ABI）实现
- `test.c`：C 测试驱动

> LeetCode 不直接支持汇编提交，本题通过本地/CI 的 C 测试程序验证。
