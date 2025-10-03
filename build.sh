# source /home/nhat/triton-shared/.venv/bin/activate
export TRITON_PLUGIN_DIRS="/Users/nhat/Desktop/triton-shared"
# export TRITON_CODEGEN_BACKENDS=""
cd /Users/nhat/Desktop/triton-shared/triton
 pip install --upgrade pip 
 pip install cmake
 pip install ninja setuptools pybind11 
# pip uninstall triton
MAX_JOBS=4 python -m setup.py build
# pip install --no-build-isolation -vvv '.[tests]' 
