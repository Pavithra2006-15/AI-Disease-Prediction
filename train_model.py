#!/usr/bin/env python3
"""
Disease Prediction Model Training Script
Trains ML models on symptom-disease data and saves the best performing model.
"""

import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import LabelEncoder
from sklearn.feature_selection import SelectKBest, chi2
from sklearn.tree import DecisionTreeClassifier
from sklearn.ensemble import RandomForestClassifier
from sklearn.naive_bayes import GaussianNB
from sklearn.metrics import accuracy_score, precision_score, recall_score, f1_score, confusion_matrix
import joblib
import warnings
warnings.filterwarnings('ignore')

def load_and_preprocess_data():
    """Load and preprocess the disease-symptom dataset"""
    print("Loading dataset...")
    df = pd.read_csv('data/disease_symptoms.csv')
    print(f"Dataset shape: {df.shape}")
    
    # Reshape data for ML processing
    symptoms_list = []
    diseases_list = []
    
    for index, row in df.iterrows():
        disease = row['Disease']
        symptoms = [str(symptom).lower().strip() for symptom in row[1:] 
                   if pd.notna(symptom) and str(symptom).strip() != '']
        
        for symptom in symptoms:
            symptoms_list.append(symptom)
            diseases_list.append(disease)
    
    # Create processed dataframe
    processed_df = pd.DataFrame({
        'symptom': symptoms_list,
        'disease': diseases_list
    })
    
    print(f"Processed dataset shape: {processed_df.shape}")
    print(f"Unique symptoms: {processed_df['symptom'].nunique()}")
    print(f"Unique diseases: {processed_df['disease'].nunique()}")
    
    return processed_df

def create_feature_matrix(processed_df):
    """Create feature matrix from processed data"""
    print("Creating feature matrix...")
    
    # Load original dataset to create proper training samples
    df = pd.read_csv('data/disease_symptoms.csv')
    
    all_symptoms = processed_df['symptom'].unique()
    all_diseases = processed_df['disease'].unique()
    
    # Create training samples with variations
    X_list = []
    y_list = []
    
    for index, row in df.iterrows():
        disease = row['Disease']
        symptoms = [str(symptom).lower().strip() for symptom in row[1:] 
                   if pd.notna(symptom) and str(symptom).strip() != '']
        
        # Create multiple samples per disease with different symptom combinations
        np.random.seed(42 + index)  # Consistent but varied seed
        
        for variation in range(8):  # Create 8 variations per disease
            feature_vector = np.zeros(len(all_symptoms))
            
            if variation == 0:
                # Full symptom set
                selected_symptoms = symptoms
            elif variation == 1:
                # 80% of symptoms
                num_symptoms = max(1, int(len(symptoms) * 0.8))
                selected_symptoms = np.random.choice(symptoms, size=num_symptoms, replace=False)
            elif variation == 2:
                # 60% of symptoms
                num_symptoms = max(1, int(len(symptoms) * 0.6))
                selected_symptoms = np.random.choice(symptoms, size=num_symptoms, replace=False)
            else:
                # Random 40-90% of symptoms
                ratio = 0.4 + 0.5 * np.random.random()
                num_symptoms = max(1, int(len(symptoms) * ratio))
                selected_symptoms = np.random.choice(symptoms, size=num_symptoms, replace=False)
            
            for symptom in selected_symptoms:
                if symptom in all_symptoms:
                    idx = list(all_symptoms).index(symptom)
                    feature_vector[idx] = 1
            
            X_list.append(feature_vector)
            y_list.append(disease)
    
    X = np.array(X_list)
    y = np.array(y_list)
    
    # Encode labels
    label_encoder = LabelEncoder()
    y_encoded = label_encoder.fit_transform(y)
    
    print(f"Feature matrix shape: {X.shape}")
    print(f"Number of symptoms (features): {len(all_symptoms)}")
    print(f"Number of training samples: {len(X)}")
    
    return X, y_encoded, label_encoder, all_symptoms

def select_features(X, y_encoded, all_symptoms):
    """Use all features - no feature selection"""
    print("Using all features (no feature selection)...")
    
    # Use SelectKBest with k='all' to select all features
    selector = SelectKBest(score_func=chi2, k='all')
    X_selected = selector.fit_transform(X, y_encoded)
    selected_features = list(all_symptoms)
    
    print(f"Using all {len(selected_features)} features")
    
    return X_selected, selector, selected_features

def train_models(X_train, X_test, y_train, y_test):
    """Train and evaluate multiple models"""
    print("Training models...")
    
    models = {
        'Decision Tree': DecisionTreeClassifier(random_state=42, max_depth=None, min_samples_split=2),
        'Random Forest': RandomForestClassifier(n_estimators=100, random_state=42, max_depth=None),
        'Naive Bayes': GaussianNB()
    }
    
    results = {}
    trained_models = {}
    
    for name, model in models.items():
        print(f"  Training {name}...")
        
        # Train model
        model.fit(X_train, y_train)
        trained_models[name] = model
        
        # Predictions
        y_pred = model.predict(X_test)
        
        # Metrics
        accuracy = accuracy_score(y_test, y_pred)
        precision = precision_score(y_test, y_pred, average='weighted', zero_division=0)
        recall = recall_score(y_test, y_pred, average='weighted', zero_division=0)
        f1 = f1_score(y_test, y_pred, average='weighted', zero_division=0)
        
        results[name] = {
            'Accuracy': accuracy,
            'Precision': precision,
            'Recall': recall,
            'F1-Score': f1
        }
        
        print(f"    Accuracy: {accuracy:.4f}")
    
    # Display results
    results_df = pd.DataFrame(results).T
    print("\nModel Performance Comparison:")
    print(results_df.round(4))
    
    # Select best model
    best_model_name = results_df['Accuracy'].idxmax()
    best_model = trained_models[best_model_name]
    best_accuracy = results_df.loc[best_model_name, 'Accuracy']
    
    print(f"\nBest model: {best_model_name} with accuracy: {best_accuracy:.4f}")
    
    return best_model, best_model_name, results_df

def save_model(model, label_encoder, selector, selected_features, all_symptoms):
    """Save model and preprocessing components"""
    print("Saving model...")
    
    model_components = {
        'model': model,
        'label_encoder': label_encoder,
        'feature_selector': selector,
        'selected_features': selected_features,
        'all_symptoms': list(all_symptoms)
    }
    
    joblib.dump(model_components, 'models/model.pkl')
    print("Model saved successfully to models/model.pkl")

def main():
    """Main training pipeline"""
    print("=== Disease Prediction Model Training ===\n")
    
    # Load and preprocess data
    processed_df = load_and_preprocess_data()
    
    # Create feature matrix
    X, y_encoded, label_encoder, all_symptoms = create_feature_matrix(processed_df)
    
    # Feature selection
    X_selected, selector, selected_features = select_features(X, y_encoded, all_symptoms)
    
    # Split data
    print("Splitting data...")
    X_train, X_test, y_train, y_test = train_test_split(
        X_selected, y_encoded, test_size=0.25, random_state=42, stratify=y_encoded
    )
    print(f"Training set: {X_train.shape[0]} samples")
    print(f"Test set: {X_test.shape[0]} samples")
    
    # Train models
    best_model, best_model_name, results_df = train_models(X_train, X_test, y_train, y_test)
    
    # Save model
    save_model(best_model, label_encoder, selector, selected_features, all_symptoms)
    
    print("\n=== Training Complete ===")
    print("You can now run the Streamlit app with: streamlit run app.py")

if __name__ == "__main__":
    main()