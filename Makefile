# 使用するコンパイラ
CXX = g++

# コンパイルオプション
# -Wall: 警告をすべて表示
# -std=c++11: C++11規格を使用
CXXFLAGS = -Wall -std=c++11 -I/usr/local/include/ac_types

# 生成する実行可能ファイル名
TARGET = ac_example

# ソースファイル
SRCS = main.cpp

# オブジェクトファイル (ソースファイル名から自動生成)
OBJS = $(SRCS:.cpp=.o)

# デフォルトのターゲット (makeとだけ打った時に実行される)
all: $(TARGET)

# リンク処理: オブジェクトファイルをまとめて実行可能ファイルを生成
$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJS)

# コンパイル処理: .cppファイルから.oファイルを生成
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# クリーンアップ用: 中間ファイルや実行可能ファイルを削除
clean:
	rm -f $(OBJS) $(TARGET)

# .PHONY: 偽物のターゲットを宣言 (ファイル名と被っても大丈夫にするおまじない)
.PHONY: all clean

