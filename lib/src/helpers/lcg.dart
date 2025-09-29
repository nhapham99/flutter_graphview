// https://en.wikipedia.org/wiki/Linear_congruential_generator#Parameters_in_common_use
const int a = 1664525;
const int c = 1013904223;
const int m = 4294967296; // 2^32

final lcg = LCG();

class LCG {
  LCG([int seed = 1]) : _state = seed;
  int _state;
  double call() {
    _state = (a * _state + c) % m;
    return _state / m;
  }
}
