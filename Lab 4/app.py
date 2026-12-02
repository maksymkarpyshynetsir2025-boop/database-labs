from flask import Flask
from controllers.client_controller import client_bp

app = Flask(__name__)


app.json.ensure_ascii = False


app.register_blueprint(client_bp, url_prefix='/api')

@app.route('/')
def index():
    return "Сервер бази даних parking_db успішно працює!"

if __name__ == '__main__':
    app.run(debug=True)