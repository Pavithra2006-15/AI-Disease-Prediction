#!/usr/bin/env python3
"""
Test script to verify the disease prediction model works correctly.
"""

import joblib
import numpy as np

def test_prediction():
    """Test the prediction function"""
    print("Testing Disease Prediction Model...")
    
    # Load model components
    try:
        components = joblib.load('models/model.pkl')
        print("[OK] Model loaded successfully")
    except Exception as e:
        print(f"[ERROR] Error loading model: {e}")
        return
    
    model = components['model']
    label_encoder = components['label_encoder']
    feature_selector = components['feature_selector']
    all_symptoms = components['all_symptoms']
    
    print(f"[OK] Model type: {type(model).__name__}")
    print(f"[OK] Available symptoms: {len(all_symptoms)}")
    print(f"[OK] Available diseases: {len(label_encoder.classes_)}")
    
    # Test predictions with different symptom combinations
    test_cases = [
        ['fever', 'headache', 'cough'],
        ['itching', 'skin_rash'],
        ['vomiting', 'nausea', 'abdominal_pain'],
        ['fatigue', 'weight_loss'],
        ['chest_pain', 'breathlessness']
    ]
    
    print("\nTesting predictions:")
    print("-" * 50)
    
    for i, symptoms in enumerate(test_cases, 1):
        try:
            # Convert symptoms to lowercase
            symptom_list = [symptom.lower().strip() for symptom in symptoms]
            
            # Create feature vector
            feature_vector = np.zeros(len(all_symptoms))
            matched_symptoms = []
            
            for symptom in symptom_list:
                if symptom in all_symptoms:
                    idx = all_symptoms.index(symptom)
                    feature_vector[idx] = 1
                    matched_symptoms.append(symptom)
            
            if len(matched_symptoms) == 0:
                print(f"Test {i}: No matching symptoms found for {symptoms}")
                continue
            
            # Apply feature selection
            feature_vector_selected = feature_selector.transform([feature_vector])
            
            # Predict
            prediction = model.predict(feature_vector_selected)[0]
            probability = model.predict_proba(feature_vector_selected)[0]
            
            # Decode prediction
            disease_name = label_encoder.inverse_transform([prediction])[0]
            confidence = max(probability)
            
            print(f"Test {i}:")
            print(f"  Symptoms: {symptoms}")
            print(f"  Matched: {matched_symptoms}")
            print(f"  Prediction: {disease_name}")
            print(f"  Confidence: {confidence:.2%}")
            print()
            
        except Exception as e:
            print(f"Test {i}: Error - {e}")
    
    print("[OK] Model testing completed!")

if __name__ == "__main__":
    test_prediction()