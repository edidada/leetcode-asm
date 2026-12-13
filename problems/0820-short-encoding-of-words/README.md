# 820. Short Encoding of Words

按长度降序排序，逐个判断是否是某个已保留词的后缀：是则丢弃，否则累加 `len + 1`。

- 时间 O(n^2 L)，空间 O(n)。