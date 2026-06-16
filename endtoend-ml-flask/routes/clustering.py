from flask import Blueprint, request, jsonify
import joblib
import numpy as np
import warnings
warnings.filterwarnings('ignore')

cluster_bp = Blueprint('cluster', __name__)
kmeans = joblib.load('./models/cluster_model.pkl')
scaler = joblib.load('./models/scaler_cluster.pkl')

"""cluster using KMeans"""
@cluster_bp.route('/', methods=['POST'])
def cluster():
    try:
        data = request.get_json()
        print(data)

        # Validation
        required_fields = ['Age', 'AnnualIncome', 'SpendingScore']
        for field in required_fields:
            if field not in data:
                return jsonify({'error': f'Missing required field: {field}'}), 400
        
        # X = np.array([[6.8,27,9.3333,0.971880,2401.0,1.4,34,-100]])
        X = np.array([
            data['Age'],
            data['AnnualIncome'],
            data['SpendingScore']
        ]).reshape(1, -1)
        X_scaled = scaler.transform(X)
        cluster = int(kmeans.predict(X_scaled)[0])
        print(cluster)

        return jsonify({
            'success': True,
            'data': cluster
        })

    except Exception as e:
        print(e)
        return jsonify({'error': 'Failed to clustering'}), 500