import sys
import os

# ensure we can import the native module copied to app/_native
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "_native"))

import stock_sim_native
print("native dummy:", stock_sim_native.dummy())
