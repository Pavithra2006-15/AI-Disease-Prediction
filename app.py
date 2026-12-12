import streamlit as st
import pandas as pd
import numpy as np
import joblib
import os
from pathlib import Path

# Page configuration
st.set_page_config(
    page_title="Disease Prediction App",
    page_icon="🏥",
    layout="wide"
)

# Sidebar
st.sidebar.title("🏥 Disease Prediction System")
st.sidebar.markdown("**Author:** AI Health Assistant")
st.sidebar.markdown("**Version:** 1.0")
st.sidebar.markdown("---")
st.sidebar.markdown("Enter your symptoms to get a disease prediction based on machine learning.")

# Main title
st.title("🩺 Symptom-Based Disease Prediction")
st.markdown("Select your symptoms from the list below to get an AI-powered disease prediction.")

@st.cache_data
def load_model_and_symptoms():
    """Load the trained model and get available symptoms"""
    try:
        # Load model components
        model_path = Path("models/model.pkl")
        if not model_path.exists():
            st.error("Model file not found. Please run the training notebook first.")
            return None, []
        
        components = joblib.load(model_path)
        all_symptoms = components['all_symptoms']
        
        # Clean and format symptoms for display
        formatted_symptoms = [symptom.replace('_', ' ').title() for symptom in all_symptoms]
        
        return components, formatted_symptoms, all_symptoms
    except Exception as e:
        st.error(f"Error loading model: {str(e)}")
        return None, [], []

def predict_disease(symptom_list, components, all_symptoms_original):
    """
    Takes a list of symptoms and predicts the most likely disease.
    Returns the disease name and confidence probability.
    """
    try:
        model = components['model']
        label_encoder = components['label_encoder']
        feature_selector = components['feature_selector']
        
        # Convert formatted symptoms back to original format
        symptom_list_original = []
        for symptom in symptom_list:
            # Convert back to original format (lowercase with underscores)
            original_symptom = symptom.lower().replace(' ', '_')
            symptom_list_original.append(original_symptom)
        
        # Create feature vector
        feature_vector = np.zeros(len(all_symptoms_original))
        matched_symptoms = []
        
        for symptom in symptom_list_original:
            if symptom in all_symptoms_original:
                idx = all_symptoms_original.index(symptom)
                feature_vector[idx] = 1
                matched_symptoms.append(symptom)
        
        if len(matched_symptoms) == 0:
            return "No matching symptoms found", 0.0, matched_symptoms
        
        # Apply feature selection
        feature_vector_selected = feature_selector.transform([feature_vector])
        
        # Predict
        prediction = model.predict(feature_vector_selected)[0]
        probability = model.predict_proba(feature_vector_selected)[0]
        
        # Decode prediction
        disease_name = label_encoder.inverse_transform([prediction])[0]
        confidence = max(probability)
        
        return disease_name, confidence, matched_symptoms
    
    except Exception as e:
        return f"Error in prediction: {str(e)}", 0.0, []

# Load model and symptoms
components, formatted_symptoms, all_symptoms_original = load_model_and_symptoms()

if components is not None:
    # Create two columns
    col1, col2 = st.columns([2, 1])
    
    with col1:
        st.subheader("Select Your Symptoms")
        
        # Multi-select for symptoms
        selected_symptoms = st.multiselect(
            "Choose symptoms you are experiencing:",
            options=formatted_symptoms,
            help="You can select multiple symptoms. Start typing to search for specific symptoms."
        )
        
        # Display selected symptoms
        if selected_symptoms:
            st.write("**Selected Symptoms:**")
            for symptom in selected_symptoms:
                st.write(f"• {symptom}")
    
    with col2:
        st.subheader("Prediction")
        
        # Predict button
        if st.button("🔍 Predict Disease", type="primary"):
            if selected_symptoms:
                with st.spinner("Analyzing symptoms..."):
                    disease, confidence, matched_symptoms = predict_disease(
                        selected_symptoms, components, all_symptoms_original
                    )
                
                # Display results
                st.success("Prediction Complete!")
                
                # Disease prediction
                st.metric(
                    label="Predicted Disease",
                    value=disease,
                    help="This is the most likely disease based on your symptoms"
                )
                
                # Confidence score
                confidence_percentage = confidence * 100
                st.metric(
                    label="Confidence Level",
                    value=f"{confidence_percentage:.1f}%",
                    help="How confident the AI is about this prediction"
                )
                
                # Confidence indicator
                if confidence_percentage >= 80:
                    st.success("High confidence prediction")
                elif confidence_percentage >= 60:
                    st.warning("Moderate confidence prediction")
                else:
                    st.error("Low confidence prediction")
                
                # Matched symptoms info
                if matched_symptoms:
                    st.info(f"Matched {len(matched_symptoms)} out of {len(selected_symptoms)} symptoms in our database")
                
            else:
                st.warning("Please select at least one symptom to make a prediction.")
    
    # Important disclaimer
    st.markdown("---")
    st.markdown("### ⚠️ Important Disclaimer")
    st.warning("""
    **This is an AI-based prediction tool for educational purposes only.**
    
    - This tool should NOT replace professional medical advice
    - Always consult with a qualified healthcare provider for proper diagnosis
    - In case of emergency, contact your local emergency services immediately
    - The predictions are based on limited data and may not be accurate
    """)
    
    # Additional information
    with st.expander("ℹ️ How it works"):
        st.markdown("""
        This disease prediction system uses machine learning algorithms trained on symptom-disease relationships:
        
        1. **Data Processing**: Your selected symptoms are converted into a format the AI can understand
        2. **Feature Selection**: The most relevant symptoms are identified using statistical methods
        3. **Prediction**: A trained machine learning model analyzes the symptom pattern
        4. **Confidence Score**: The system provides a confidence level for its prediction
        
        **Model Details:**
        - Algorithm: Random Forest / Decision Tree / Naive Bayes (best performing)
        - Features: Top 15 most important symptoms
        - Training: Based on disease-symptom relationship data
        """)
    
    # Statistics
    with st.expander("📊 System Statistics"):
        if components:
            st.markdown(f"""
            - **Total Symptoms in Database**: {len(all_symptoms_original)}
            - **Available Diseases**: {len(components['label_encoder'].classes_)}
            - **Selected Features**: {len(components['selected_features'])}
            """)

else:
    st.error("""
    **Model not found!** 
    
    Please run the training notebook (`disease_prediction.ipynb`) first to train and save the model.
    
    Steps:
    1. Install requirements: `pip install -r requirements.txt`
    2. Run the Jupyter notebook: `jupyter notebook disease_prediction.ipynb`
    3. Execute all cells to train and save the model
    4. Then run this Streamlit app: `streamlit run app.py`
    """)

# Footer
st.markdown("---")
st.markdown("*Built with Streamlit and Scikit-learn*")