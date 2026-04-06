from flask import Flask, jsonify
import json

app = Flask(__name__)

@app.route('/subjects', methods=['GET'])
def get_subjects():
    # Load preprocessed data from shapes3d_data.json
    with open('shapes3d_data.json') as f:
        data = json.load(f)
    return jsonify(data)

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0')  # Make server accessible on all network interfaces
