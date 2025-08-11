#include <iostream>
#include <ac_int.h> 
#include <ac_fixed.h> 

int main() {
    ac_fixed<3,1, false> a;
    ac_fixed<8,2, false> b;

    // 値を代入
    a = 0;
    b = 0;

    // ac_int同士の足し算
    // 結果を格納する変数のビット幅は、オーバーフローしないようにより大きく取るのが一般的です。

    // 結果を出力
    for (size_t i=0; i<10; ++i) {
      auto sum = a + b;
      std::cout << a << " + " << b << " = " << sum << std::endl;
      ++a;
      ++b;
    }

    return 0;
}

