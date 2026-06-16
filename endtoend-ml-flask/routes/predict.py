from flask import Blueprint, request, jsonify
import joblib
import numpy as np
import warnings
warnings.filterwarnings('ignore')

predict_bp = Blueprint('predict', __name__)
rf = joblib.load('./models/regression_model.pkl')

"""Predict using Regression"""
@predict_bp.route('/', methods=['POST'])
def predict():
    try:
        data = request.get_json()
        print(data)

        # return jsonify({'data': data}), 200

        # Validation
        required_fields = ['MedInc', 'HouseAge', 'AveRooms', 'AveBedrms', 'Population', 'AveOccup', 'Latitude', 'Longitude']
        for field in required_fields:
            if field not in data:
                return jsonify({'error': f'Missing required field: {field}'}), 400
        
        # X = np.array([[6.8,27,9.3333,0.971880,2401.0,1.4,34,-100]])
        X = np.array([
            data['MedInc'],
            data['HouseAge'],
            data['AveRooms'],  
            data['AveBedrms'],
            data['Population'],
            data['AveOccup'],
            data['Latitude'],
            data['Longitude']
        ]).reshape(1, -1)
        y_pred = (rf.predict(X)[0])
        print(f"{y_pred:.3f}")

        if y_pred:
            return jsonify({
                'success': True,
                'data': f"{y_pred:.3f}"
            })
    except Exception as e:
        print(e)
        return jsonify({'error': 'Failed to predict'}), 500