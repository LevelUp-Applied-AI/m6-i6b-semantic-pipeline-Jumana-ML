#!/bin/bash

if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    py -3.11 -m venv .venv
fi

source venv/Scripts/activate


echo "Updating pip..."
pip install --upgrade pip


if [ -f "requirements.txt" ]; then
    echo "Installing dependencies from requirements.txt..."
    pip install -r requirements.txt
else
    echo "❌ Error: requirements.txt not found!"
    exit 1
fi

echo "Downloading spaCy English model..."
python -m spacy download en_core_web_sm



# 6. تشغيل ملف الفحص للتأكد من الجاهزية
echo "Running environment check..."
python test_environment.py

echo "Run: source venv/Scripts/activate"