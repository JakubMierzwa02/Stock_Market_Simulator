#include <pybind11/pybind11.h>

extern int market_core_dummy();

PYBIND11_MODULE(stock_sim_native, m) {
  m.doc() = "stock-sim native module (stub)";
  m.def("dummy", &market_core_dummy);
}
