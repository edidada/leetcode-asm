# 187. Repeated DNA Sequences

- 语言：NASM / GAS（AT&T），System V AMD64 ABI
- 思路：10 个碱基编码为 20 位整数，1 MB 计数表记录「未出现 / 出现一次 / 已输出」，滑动窗口扫描。
- 复杂度：时间 O(n·10)，空间 O(4^10)。

## 测试

- `AAAAACCCCCAAAAACCCCCCAAAAAGGGTTT` 期望两个子串，按首次重复顺序输出。
- 11 个 A 期望 `AAAAAAAAAA`；长度不足 10 返回空。