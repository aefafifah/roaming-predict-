@echo off
echo ========================================
echo SETUP UAS - USING UTS VENV
echo ========================================
echo.

echo 1. Creating UAS directory...
mkdir D:\SEM 7\BIGDATAAI\uas 2>nul
cd /d D:\SEM 7\BIGDATAAI\uas

echo 2. Activating UTS virtual environment...
call "D:\SEM 7\BIGDATAAI\midterm\nay-midterm\.venv\Scripts\activate.bat"

echo 3. Checking environment...
python --version
python -c "import sys; print('Python path:', sys.executable)"

echo 4. Installing additional packages if needed...
pip install pyspark==3.5.0 pandas==2.0.3 matplotlib seaborn scikit-learn

echo 5. Creating UAS project structure...
mkdir data
mkdir results
mkdir notebooks

echo.
echo ========================================
echo UAS PROJECT READY!
echo Virtual Environment: UTS VENV
echo Location: D:\SEM 7\BIGDATAAI\uas
echo ========================================
echo.
pause