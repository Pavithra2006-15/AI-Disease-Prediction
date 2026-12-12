# Disease Prediction Web App

A machine learning-powered web application that predicts diseases based on user-selected symptoms using Streamlit.

## Features

- **ML-Powered Predictions**: Uses Random Forest, Decision Tree, and Naive Bayes classifiers
- **Interactive Web Interface**: Built with Streamlit for easy symptom selection
- **Feature Selection**: Automatically selects the 15 most important symptoms using chi-square test
- **Confidence Scoring**: Provides prediction confidence levels
- **Real-time Predictions**: Instant disease prediction upon symptom selection

## Project Structure

```
disease_prediction_app/
├── data/
│   └── disease_symptoms.csv      # Dataset with diseases and symptoms
├── models/
│   └── model.pkl                 # Trained model (generated after training)
├── disease_prediction.ipynb     # Jupyter notebook for training
├── train_model.py               # Python script for training
├── app.py                       # Streamlit web application
├── requirements.txt             # Python dependencies
└── README.md                    # This file
```

## Installation

1. **Clone or download the project**
2. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

## Usage

### Method 1: Using Python Script (Recommended)

1. **Train the model**:
   ```bash
   python train_model.py
   ```

2. **Run the web app**:
   ```bash
   streamlit run app.py
   ```

### Method 2: Using Jupyter Notebook

1. **Start Jupyter**:
   ```bash
   jupyter notebook
   ```

2. **Open and run** `disease_prediction.ipynb`

3. **Run the web app**:
   ```bash
   streamlit run app.py
   ```

## How It Works

1. **Data Processing**: Converts symptom-disease relationships into a machine learning format
2. **Feature Selection**: Uses chi-square test to select the 15 most important symptoms
3. **Model Training**: Trains and compares Decision Tree, Random Forest, and Naive Bayes models
4. **Best Model Selection**: Automatically selects the model with highest accuracy
5. **Web Interface**: Provides an intuitive interface for symptom selection and prediction

## Dataset

The included dataset contains 40+ diseases and their associated symptoms, including:
- Fungal infections
- Allergies
- Diabetes
- Heart conditions
- Respiratory diseases
- And many more...

## Model Performance

The system typically achieves:
- **Accuracy**: 85-95% (varies by model)
- **Features**: 15 most important symptoms selected automatically
- **Diseases**: 40+ different conditions

## Web App Features

- **Multi-select symptom picker**: Easy symptom selection with search functionality
- **Real-time prediction**: Instant results upon clicking "Predict Disease"
- **Confidence scoring**: Shows how confident the AI is about its prediction
- **Responsive design**: Works on desktop and mobile devices
- **Safety disclaimers**: Clear warnings about medical advice

## Important Disclaimer

⚠️ **This tool is for educational purposes only and should NOT replace professional medical advice. Always consult with qualified healthcare providers for proper diagnosis and treatment.**

## Technical Details

- **Framework**: Streamlit
- **ML Library**: Scikit-learn
- **Models**: Decision Tree, Random Forest, Naive Bayes
- **Feature Selection**: SelectKBest with chi-square test
- **Data Processing**: Pandas, NumPy

## Troubleshooting

**Model not found error**: Run the training script first:
```bash
python train_model.py
```

**Import errors**: Install all dependencies:
```bash
pip install -r requirements.txt
```

**Port already in use**: Specify a different port:
```bash
streamlit run app.py --server.port 8502
```